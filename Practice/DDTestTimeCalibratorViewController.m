//
//  DDTestTimeCalibratorViewController.m
//  Practice
//
//  Created by ByteDance on 2025/1/23.
//

#import "DDTestTimeCalibratorViewController.h"
#import <sys/sysctl.h>
#import <Foundation/Foundation.h>
//#import <AWEFoundationKit/AWEStorage+AWEFoundation.h>


@interface NSDate (AWEAdditions)

// 单位：ms
+ (void)awe_adjustWithServerTime:(long long)serverTime;

// 单位：ms
+ (long long)awe_currentServerTime;

@end

static long long kServerTimeInterval = 0;

@implementation NSDate (AWEAdditions)

+ (void)awe_adjustWithServerTime:(long long)serverTime
{
    if (serverTime > 0) {
        long long currentTime = [[self date] timeIntervalSince1970] * 1000;
        kServerTimeInterval = currentTime - serverTime;
    }
}

+ (long long)awe_currentServerTime
{
    long long currentTime = [[self date] timeIntervalSince1970] * 1000;
    return currentTime - kServerTimeInterval;
}

@end



static NSString *const kCalibratorTimeInterval = @"kCalibratorTimeInterval";
static NSString *const kCalibratorBootTime = @"kCalibratorBootTime";
static NSString *const kCalibratorServerTime = @"kCalibratorServerTime";

static long long kCalibratorTimeIntervalTolerance = 10; // 为防止时间校准频繁更新导致时间波动
static NSTimeInterval kServerInvalidTimeLowerThreshold = 999999999.0; // 防止服务端下发10位时间戳，导致客户端矫正错误，拦截9位数，即 2001-09-09 09:46:39
static NSTimeInterval kServerInvalidTimeHigherThreshold = 1000000000000.0; // 防止宿主端传入13位时间戳，导致客户端矫正错误，拦截13位数，即 33658-09-27 09:46:40


@interface NSDate (Calibrator)

+ (void)calibrator_updateServerTime:(NSTimeInterval)serverTime;
+ (NSTimeInterval)calibrator_serverTime;
@end

@interface TTKCalibrator : NSObject
@property (nonatomic, assign) NSTimeInterval cacheTimeInteval;
@end


/*
 参考抖音方案：【激励中台】iOS 时间校准重构技术方案
 code：https://bits.bytedance.net/code/growth_client/BDUGLuckyDog/blob/lucky/dev/BDUGLuckyDog/Classes/Basic/Calibrator/BDUGLuckyDogCalibratorManagerV2.m
 1. 什么时候矫正？ 每次response返回时计算timeInteval，如果和上一次的diff超过宽容度则更新timeInteval，并持久化。（为了避免频繁写，仅在UIApplicationWillResignActiveNotification持久化timeInteval）
 2. 怎么感知到手机重启并矫正？
 初始化时判断「这次开机的本地时间戳和上次开机的本地时间戳diff>2」 或 「按照上次app生命周期中的timeInteval计算到的当前服务器时间<上次app生命周期中最后一次矫正的服务器时间」则认为手机重启，更新timeInteval为0；否则直接取持久化的timeInteval数据
 如果没有最近一次矫正的服务器时间或没有上次timeInteval或者没有上次开机时间，说明可能是app清理过缓存，需要等待下次response才能进行矫正，所以此时更新timeInteval为0
 也就是说，只有开机后第一次打开app且一次网络请求都没有返回的情况下，timeInteval为0，拿不到serverTime，其他情况都能正常拿到serverTime
 */
@implementation TTKCalibrator

// MARK: - Lifecycle

+ (TTKCalibrator *)sharedInstance
{
    static TTKCalibrator *_sharedManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedManager = [[self alloc] init];
    });
    return _sharedManager;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self p_recoverServerTimeFromCache];
        [self p_setupNotification];
    }
    return self;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)p_recoverServerTimeFromCache {
    NSTimeInterval lastSystemBootTime;
//    = [AWEFoundationStorage() doubleForKey:kCalibratorBootTime];
    NSTimeInterval lastServerTime;
//    = [AWEFoundationStorage() doubleForKey:kCalibratorServerTime];
    NSTimeInterval timeInterval;
//    = [AWEFoundationStorage() doubleForKey:kCalibratorTimerInterval];
    if (lastSystemBootTime <= 0 || lastServerTime <= 0 || timeInterval <= 0) {
        self.cacheTimeInteval = 0;
        [self p_clearCache];
        return;
    }
    NSTimeInterval systemBootTime = [self.class systemBootTime];
    NSTimeInterval currentTimeStamp = [self.class elapsedBootDuration];
    NSTimeInterval calculateServerTime = currentTimeStamp + timeInterval;
    if (fabs(systemBootTime - lastSystemBootTime) > 2 || calculateServerTime < lastServerTime) {
        // 如果是开机后第一次打开app，那么需要重新缓存kCalibratorTimeInterval 不能用上次的缓存值
        self.cacheTimeInteval = 0;
        [self p_clearCache];
    } else {
        self.cacheTimeInteval = timeInterval;
    }
}

// MARK: - Notification

- (void)p_setupNotification {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(p_onAppWillResignActive:) name:UIApplicationWillResignActiveNotification object:nil];
}

- (void)p_onAppWillResignActive:(NSNotification *)notification {
    NSTimeInterval bootDuration = [self.class elapsedBootDuration];
    NSLog(@"ddtest p_onAppWillResignActive %f", bootDuration);
    NSTimeInterval lastSystemBootTime = [self.class systemBootTime];
    NSTimeInterval lastServerTime = [self serverTime];
    NSTimeInterval timeInterval = self.cacheTimeInteval;
//    [AWEFoundationStorage() setDouble:lastSystemBootTime forKey:kCalibratorBootTime];
//    [AWEFoundationStorage() setDouble:lastServerTime forKey:kCalibratorServerTime];
//    [AWEFoundationStorage() setDouble:timeInterval forKey:kCalibratorTimerInterval];
}

// MARK: - Utils

/// 开机的本地时间戳，单位s
+ (NSTimeInterval)systemBootTime {
    struct timeval bootTime;
    int mib[2] = {CTL_KERN, KERN_BOOTTIME};
    size_t size = sizeof(bootTime);
    double systemBootTime = 0;
    if(sysctl(mib, 2, &bootTime, &size, NULL, 0) != - 1 && bootTime.tv_sec != 0) {
        systemBootTime = bootTime.tv_sec;
        systemBootTime += (double)(bootTime.tv_usec) / 1000000.0;
    }
    return systemBootTime;
}

/// 从开机到现在的时间，单位s
+ (NSTimeInterval)elapsedBootDuration {
    if (@available(iOS 10.0, *)) {
        double machTime = clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW);
        if (machTime) {
            return machTime / NSEC_PER_SEC;
        }
    }
    return [self fallbackElapsedBootDuration];
}

/// 从开机到现在的时间，单位s
+ (NSTimeInterval)fallbackElapsedBootDuration {
    struct timeval bootTime;
    int mib[2] = {CTL_KERN, KERN_BOOTTIME};
    size_t size = sizeof(bootTime);
    struct timeval now;
    struct timezone tz;
    gettimeofday(&now, &tz);
    double uptime = 0;
    if(sysctl(mib, 2, &bootTime, &size, NULL, 0) != - 1 && bootTime.tv_sec != 0) {
        uptime = now.tv_sec - bootTime.tv_sec;
        uptime += (double)(now.tv_usec - bootTime.tv_usec) / 1000000.0;
    }
    return uptime;
}

- (void)p_clearCache
{
    //    [AWEFoundationStorage() removeObjectForKey:kCalibratorBootTime];
    //    [AWEFoundationStorage() removeObjectForKey:kCalibratorServerTime];
    //    [AWEFoundationStorage() removeObjectForKey:kCalibratorTimerInterval];
}

// MARK: - Public

/// 时间矫正
/// - Parameter serverTime: 服务端时间，单位ms
- (void)updateServerTime:(NSTimeInterval)serverTime
{
    NSTimeInterval currentTimeStamp = [self.class elapsedBootDuration];
    if (currentTimeStamp <= 0) {
        return;
    }
    if (serverTime <= kServerInvalidTimeLowerThreshold || serverTime >= kServerInvalidTimeHigherThreshold) {
        return;
    }
    NSTimeInterval timeInteval = serverTime / MSEC_PER_SEC - currentTimeStamp;
    if (self.cacheTimeInteval == 0 || fabs(self.cacheTimeInteval - timeInteval) > kCalibratorTimeIntervalTolerance) {
        self.cacheTimeInteval = timeInteval;
    }
}

- (NSTimeInterval)serverTime
{
    // TODO: @chenfan.dd 浮点数比较
    if (self.cacheTimeInteval == 0) {
        return 0;
    } else {
        NSTimeInterval systemBootTime = [self.class elapsedBootDuration];
        return systemBootTime + self.cacheTimeInteval;
    }
}

@end


@implementation NSDate (Calibrator)

+ (void)calibrator_updateServerTime:(NSTimeInterval)serverTime
{
    [[TTKCalibrator sharedInstance] updateServerTime:serverTime];
}

+ (NSTimeInterval)calibrator_serverTime
{
    return [[TTKCalibrator sharedInstance] serverTime];
}

@end



@interface DDTestTimeCalibratorViewController ()

@end

@implementation DDTestTimeCalibratorViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UILabel *label = [UILabel new];
    label.adjustsFontSizeToFitWidth = YES;
    label.textAlignment = NSTextAlignmentCenter;

    label.backgroundColor = [UIColor redColor];
    label.textColor = [UIColor blackColor];
    label.text = @"   测试测试    ";
//    [label sizeToFit];
    CGSize size = [label intrinsicContentSize];
    label.frame = CGRectMake(100, 500, size.width, size.height);
    [self.view addSubview:label];
    //    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(100, 600, 70, 30)];
//    button.backgroundColor = [UIColor whiteColor];
//    [button setTitle:@"updateservertime" forState:UIControlStateNormal];
//    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
//    [button addTarget:self action:@selector(updateservertime)  forControlEvents:UIControlEventTouchUpInside];
//    [self.view addSubview:button];
//    
//    UIButton *button1 = [[UIButton alloc] initWithFrame:CGRectMake(200, 600, 70, 30)];
//    button1.backgroundColor = [UIColor whiteColor];
//    [button1 setTitle:@"getservertime" forState:UIControlStateNormal];
//    [button1 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
//    [button1 addTarget:self action:@selector(getservertime)  forControlEvents:UIControlEventTouchUpInside];
//    [self.view addSubview:button1];
}

- (void)updateservertime
{
    [NSDate calibrator_updateServerTime:[[NSDate date] timeIntervalSince1970]];
}

- (void)getservertime
{
    NSLog(@"servertime: %f", [NSDate calibrator_serverTime]);
}
@end

