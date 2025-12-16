//
//  DDTestGestureViewController.m
//  Practice
//
//  Created by ByteDance on 2023/12/2.
//

#import "DDTestGestureViewController.h"
#import <objc/runtime.h>
#import "UICheckMarkGestureRecognizer.h"

@interface UITouch (MyTouch)
@end

@implementation UITouch (MyTouch)

+ (void)load
{
    [self loadTouch];
//    [self loadGestureEnv];
}

+ (void)loadTouch
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        Class class = [self class];

        SEL originalSelector = @selector(init);
        SEL swizzledSelector = @selector(touch_init);

        Method originalMethod = class_getInstanceMethod(class, originalSelector);
        Method swizzledMethod = class_getInstanceMethod(class, swizzledSelector);
        // 避免交换到父类的方法，先尝试添加被交换方法的新实现IMP
        BOOL didAddMethod = class_addMethod(class,
                                            originalSelector,
                                            method_getImplementation(swizzledMethod),
                                            method_getTypeEncoding(swizzledMethod));
        
        if (didAddMethod) { //添加成功：则表明没有实现IMP，将源SEL的IMP替换到交换SEL的IMP
            class_replaceMethod(class,
                                swizzledSelector,
                                method_getImplementation(originalMethod),
                                method_getTypeEncoding(originalMethod));
        } else { //添加失败：表明已实现，则可以直接交换实现IMP
            method_exchangeImplementations(originalMethod, swizzledMethod);
        }
    });
}

- (instancetype)touch_init
{
//    NSLog(@"UITouch init");
    return [self touch_init];
}

@end


@interface DDTapGestureRecognizer : UITapGestureRecognizer

@end

@implementation DDTapGestureRecognizer

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"DDTapGestureRecognizer touchesBegan view %@ %p",NSStringFromClass(self.view.class), self.view);
    [super touchesBegan:touches withEvent:event];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"DDTapGestureRecognizer touchesMoved view %@ %p",NSStringFromClass(self.view.class), self.view);
    [super touchesMoved:touches withEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"DDTapGestureRecognizer touchesEnded view %@ %p",NSStringFromClass(self.view.class), self.view);
    [super touchesEnded:touches withEvent:event];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"DDTapGestureRecognizer touchesCancelled view %@ %p",NSStringFromClass(self.view.class), self.view);
    [super touchesCancelled:touches withEvent:event];
}

@end


@interface DDTestTargetActionParentView : UIView

@end

@implementation DDTestTargetActionParentView

- (CGSize)intrinsicContentSize
{
    NSLog(@"DDTestTargetActionParentView intrinsicContentSize");
    return [super intrinsicContentSize];
}

- (void)layoutSubviews
{
    NSLog(@"DDTestTargetActionParentView layoutSubviews");
    [super layoutSubviews];
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event
{
    NSLog(@"parent hittest");
    return [super hitTest:point withEvent:event];
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer
{
    NSLog(@"DDTestTargetActionParentView gestureRecognizerShouldBegin");
    return [super gestureRecognizerShouldBegin:gestureRecognizer];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"parent %p touchesBegan", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesBegan:touches withEvent:event];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"parent %p touchesMoved", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//            NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesMoved:touches withEvent:event];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"parent %p touchesCancelled", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesCancelled:touches withEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"parent %p touchesEnded", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesEnded:touches withEvent:event];
}

@end

@interface DDTestTargetActionChildView : UIButton
//<UIGestureRecognizerDelegate>

@end

@implementation DDTestTargetActionChildView

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event
{
    NSLog(@"child %p hittest", self);
    return [super hitTest:point withEvent:event];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"child %p touchesBegan", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"Touch: %@, touch.gestureRecognizer: %@", obj, obj.gestureRecognizers);
//    }];
    [super touchesBegan:touches withEvent:event];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"child %p touchesMoved", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//            NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesMoved:touches withEvent:event];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"child %p touchesCancelled", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesCancelled:touches withEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"child %p touchesEnded", self);
//    [touches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"UITouch: %p, phase = %d, tapCount = %d, view = %p", obj, obj.phase, obj.tapCount, obj.view);
//    }];
    [super touchesEnded:touches withEvent:event];
}

// UIGestureRecognizerDelegate
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer
{
    BOOL success = [super gestureRecognizerShouldBegin:gestureRecognizer];
    NSLog(@"DDTestTargetActionChildView gestureRecognizerShouldBegin: %d", success);
//    return YES;
    return success;
}

//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveEvent:(UIEvent *)event
//{
//    NSLog(@"%@ gestureRecognizerShouldReceiveEvent: %@", [self viewName:gestureRecognizer.view], gestureRecognizer.name);
////    [event.allTouches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
////        NSLog(@"Touch: %@, touch.gestureRecognizer: %@", obj, obj.gestureRecognizers);
////    }];
//    return YES;
//}

//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(nonnull UITouch *)touch
//{
//    NSLog(@"%@ gestureRecognizerShouldReceiveTouch: %@", [self viewName:gestureRecognizer.view], gestureRecognizer.name);
////    NSLog(@"Touch: %@, touch.gestureRecognizer: %@", touch, touch.gestureRecognizers);
//    return YES;
//}

//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
//{
//    NSLog(@"childView shouldRecognizeSimultaneouslyWithGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
//    return YES;
//}
//
//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRequireFailureOfGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
//{
//    NSLog(@"shouldRequireFailureOfGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
//    return NO;
//}
//
//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
//{
//    NSLog(@"shouldBeRequiredToFailByGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
//    return NO;
//}
- (NSString *)viewName:(UIView *)view
{
    NSString *str = @"";
    if (view.tag == 1000) {
        str = @"parent";
    }
    if (view.tag == 1001) {
        str = @"child1";
    }
    if (view.tag == 1002) {
        str = @"child2";
    }
    if (view.tag == 1003) {
        str = @"child3";
    }
    return [NSString stringWithFormat:@"%@ %p", str, view];
}

@end


@interface DDTestTargetActionChildViewOverrideHittest : DDTestTargetActionChildView

@end

@implementation DDTestTargetActionChildViewOverrideHittest
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event
{
    NSLog(@"child %p hittest", self);
    return nil;
}
@end

@interface DDTestGestureViewController ()<UIGestureRecognizerDelegate>
@property(nonatomic, strong) UIView *parentView;
@property (nonatomic, strong, nonnull) NSMutableDictionary<NSString *, NSString *> *dict;
@property (nonatomic, strong, nonnull) NSMutableArray<UILabel *> *foryouLabel;
@property (nonatomic, strong, nonnull) NSMutableArray<UILabel *> *followingLabel;
@property (nonatomic, strong, nonnull) NSMutableArray<UILabel *> *friendsLabel;

@property (nonatomic, strong) NSTimer *pollingTimer;

@end

@implementation DDTestGestureViewController

- (instancetype)init
{
    self = [super init];
    if (self) {
        // App生命周期
//        [[NSNotificationCenter defaultCenter] addObserver:self
//                                                 selector:@selector(_appWillResignActive)
//                                                     name:UIApplicationWillResignActiveNotification
//                                                   object:nil];
//        [[NSNotificationCenter defaultCenter] addObserver:self
//                                                 selector:@selector(_appDidEnterBackground)
//                                                     name:UIApplicationDidEnterBackgroundNotification
//                                                   object:nil];
//        [[NSNotificationCenter defaultCenter] addObserver:self
//                                                 selector:@selector(_appDidBecomeActive)
//                                                     name:UIApplicationDidBecomeActiveNotification
//                                                   object:nil];
//        [[NSNotificationCenter defaultCenter] addObserver:self
//                                                 selector:@selector(_appWillEnterForeground)
//                                                     name:UIApplicationWillEnterForegroundNotification
//                                                   object:nil];
//        static int i = 0;
//        self.pollingTimer = [NSTimer scheduledTimerWithTimeInterval:1 repeats:YES block:^(NSTimer * _Nonnull timer) {
//            NSLog(@"Outreach App Install Timer: polling %d", i++);
//        }];
    }
    return self;
}

- (void)_appWillResignActive
{
    NSLog(@"Outreach App Install Timer: appWillResignActive");
}

- (void)_appDidEnterBackground
{
    NSLog(@"Outreach App Install Timer: appDidEnterBackground");
}

- (void)_appDidBecomeActive
{
    NSLog(@"Outreach App Install Timer: appDidBecomeActive");
}

- (void)_appWillEnterForeground
{
    NSLog(@"Outreach App Install Timer: appWillEnterForeground");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupLabel];
    [self startPolling];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self startPolling];
    });
}

- (void)startPolling
{
    dispatch_async(dispatch_queue_create("com.m2.serialQueue", DISPATCH_QUEUE_SERIAL), ^{
        if (self.pollingTimer) {
            [self.pollingTimer invalidate];
            self.pollingTimer = nil;
        }
        static int i = 0;
        NSLog(@"dispatch_async");
        self.pollingTimer = [NSTimer scheduledTimerWithTimeInterval:1 repeats:YES block:^(NSTimer * _Nonnull timer) {
            NSLog(@"Outreach App Install Timer: polling %d", i++);
        }];
        [NSRunLoop.currentRunLoop addTimer:self.pollingTimer forMode:NSRunLoopCommonModes];
        [NSRunLoop.currentRunLoop run];
    });
}

- (UILabel *)makeLabel:(NSString *)text
{
    UILabel *followingLabel = [UILabel new];
    followingLabel.backgroundColor = [UIColor yellowColor];
    followingLabel.textColor = [UIColor blackColor];
    followingLabel.text =text;
    followingLabel.font = [UIFont boldSystemFontOfSize:15];
    [followingLabel sizeToFit];
    followingLabel.transform = CGAffineTransformMakeScale(1, 1);
    return followingLabel;
}

- (void)setupLabel
{
    self.followingLabel = [NSMutableArray array];
    self.friendsLabel = [NSMutableArray array];
    self.foryouLabel = [NSMutableArray array];
    
    UILabel *followingLabel = [self makeLabel:@"Following"];
    UILabel *followingLabelJP = [self makeLabel:@"フォロー中"];
    UILabel *followingLabelKR = [self makeLabel:@"팔로잉"];
    [self.followingLabel addObject:followingLabel];
    [self.followingLabel addObject:followingLabelJP];
    [self.followingLabel addObject:followingLabelKR];

    UILabel *friendsLabel = [self makeLabel:@"Friends"];
    UILabel *friendsLabelJP = [self makeLabel:@"友達"];
    UILabel *friendsLabelKR = [self makeLabel:@"친구"];
    [self.friendsLabel addObject:friendsLabel];
    [self.friendsLabel addObject:friendsLabelJP];
    [self.friendsLabel addObject:friendsLabelKR];
    
    UILabel *foryouLabel = [self makeLabel:@"For You"];
    UILabel *foryouLabelJP = [self makeLabel:@"おすすめ"];
    UILabel *foryouLabelKR = [self makeLabel:@"추천"];
    [self.foryouLabel addObject:foryouLabel];
    [self.foryouLabel addObject:foryouLabelJP];
    [self.foryouLabel addObject:foryouLabelKR];
    
    [self.followingLabel enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.view addSubview:obj];
        obj.frame = CGRectMake(100, 200 + idx * 100, obj.frame.size.width, obj.frame.size.height);
    }];
    
    [self.friendsLabel enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.view addSubview:obj];
        UILabel *latestLabel = [self.followingLabel objectAtIndex:idx];
        obj.frame = CGRectMake(latestLabel.frame.origin.x + latestLabel.frame.size.width + 10, 200 + idx * 100, obj.frame.size.width, obj.frame.size.height);
    }];
    
    [self.foryouLabel enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.view addSubview:obj];
        UILabel *latestLabel = [self.friendsLabel objectAtIndex:idx];
        obj.frame = CGRectMake(latestLabel.frame.origin.x + latestLabel.frame.size.width + 10, 200 + idx * 100, obj.frame.size.width, obj.frame.size.height);
    }];
}

- (void)setupUI
{
    self.view.tag = 999;
//    UITapGestureRecognizer *mainGes = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(onMainGes:)];
//    mainGes.name = @"main-ges";
//    mainGes.delegate = self;
//    [self.view addGestureRecognizer:mainGes];

    DDTestTargetActionParentView *parentView1 = [[DDTestTargetActionParentView alloc] initWithFrame:CGRectMake(100, 100, 200, 400)];
//    parentView1.translatesAutoresizingMaskIntoConstraints = NO;
    self.parentView = parentView1;
    parentView1.tag = 1000;
    parentView1.backgroundColor = [UIColor redColor];
//    [parentView1 addTarget:self action:@selector(parentTapAction) forControlEvents:UIControlEventTouchUpInside];
    DDTapGestureRecognizer *parentGes1 = [[DDTapGestureRecognizer alloc] initWithTarget:self action:@selector(onParentGes1:)];
//    parentGes1.minimumPressDuration = 0.f;
//    parentGes1.cancelsTouchesInView = NO;
    //    UILongPressGestureRecognizer *parentGes1 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(tapParentGes1:)];
//    parentGes1.minimumPressDuration = 0.f;
//    parentGes1.cancelsTouchesInView = NO;
    parentGes1.name = @"parent-ges";
    parentGes1.cancelsTouchesInView = NO;
    parentGes1.delegate = self;
    [parentView1 addGestureRecognizer:parentGes1];

    DDTapGestureRecognizer *parentGes2 = [[DDTapGestureRecognizer alloc] initWithTarget:self action:@selector(onParentGes2:)];
    parentGes2.name = @"parent-ges2";
    parentGes2.delegate = self;
//    [parentView1 addGestureRecognizer:parentGes2];

    
    [self.view addSubview:parentView1];
    
//    UIView *childView = [[UIView alloc] initWithFrame:CGRectMake(20, 20, 50, 50)];
    DDTestTargetActionChildView *childView = [[DDTestTargetActionChildView alloc] initWithFrame:CGRectMake(20, 300, 150, 100)];
    childView.tag = 1001;
    childView.backgroundColor = [UIColor greenColor];
    DDTapGestureRecognizer *ges = [[DDTapGestureRecognizer alloc] initWithTarget:self action:@selector(onChildGes:)];
    ges.name = @"child-ges1";
    ges.delegate = self;
    [childView addGestureRecognizer:ges];
    [parentView1 addSubview:childView];
    
//    UIView *childView2 = [[UIView alloc] initWithFrame:CGRectMake(20, 100, 50, 50)];
//    childView2.tag = 1002;
//    childView2.backgroundColor = [UIColor yellowColor];
//    UITapGestureRecognizer *ges2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(onChild2Ges:)];
//    ges2.name = @"ges2";
//    ges2.delegate = self;
//    [childView addGestureRecognizer:ges2];
//    [parentView1 addSubview:childView2];

//    UIView *parentView2 = [[UIView alloc] initWithFrame:CGRectMake(100, 400, 200, 200)];
//    parentView2.tag = 1002;
//    parentView2.backgroundColor = [UIColor redColor];
//    UILongPressGestureRecognizer *parentGes2 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(tapParentGes2:)];
//    parentGes2.delegate = self;
//    parentGes2.minimumPressDuration = 0.f;
//    parentGes2.cancelsTouchesInView = NO;
//    [parentView2 addGestureRecognizer:parentGes2];
//    [self.view addSubview:parentView2];
    
    DDTestTargetActionChildView *button = [[DDTestTargetActionChildView alloc] initWithFrame:CGRectMake(20, 100, 50, 50)];
    button.backgroundColor = [UIColor yellowColor];
    [button setTitle:@"button" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button addTarget:self action:@selector(buttonAction)  forControlEvents:UIControlEventTouchUpInside];
    
//    UITapGestureRecognizer *buttonGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(buttonGesture)];
//    buttonGesture.delegate = self;
//    buttonGesture.cancelsTouchesInView = NO;
//    [button addGestureRecognizer:buttonGesture];
    [parentView1 addSubview:button];
    
    
    DDTestTargetActionChildView *childView3 = [[DDTestTargetActionChildView alloc] initWithFrame:CGRectMake(20, 180, 150, 100)];
//    childView3.userInteractionEnabled = NO;
    childView3.multipleTouchEnabled = YES;
    childView3.tag = 1003;
    childView3.backgroundColor = [UIColor yellowColor];
//    [childView3 addTarget:self action:@selector(childTapAction) forControlEvents:UIControlEventTouchUpInside];
//    DDTapGestureRecognizer *childGes3 = [[DDTapGestureRecognizer alloc] initWithTarget:self action:@selector(onChild3Ges:)];
//    childGes3.name = @"child-ges3";
//    childGes3.delegate = childView3;
//    childGes3.delaysTouchesEnded = NO;
//    [childView3 addGestureRecognizer:childGes3];
    [parentView1 addSubview:childView3];
}
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer
{
//    if ([gestureRecognizer.name isEqualToString:@"ges2"]) {
//        NSLog(@"%@ gestureRecognizerShouldBegin: %@ %d", [self viewName:gestureRecognizer.view], gestureRecognizer.name, 0);
//        return NO;
//    }
    NSLog(@"%@ gestureRecognizerShouldBegin: %@ %d", [self viewName:gestureRecognizer.view], gestureRecognizer.name, 1);
    return YES;
}
- (NSString *)viewName:(UIView *)view
{
    NSString *str = @"";
    if (view.tag == 999) {
        str = @"main";
    }
    if (view.tag == 1000) {
        str = @"parent";
    }
    if (view.tag == 1001) {
        str = @"child1";
    }
    if (view.tag == 1002) {
        str = @"child2";
    }
    if (view.tag == 1003) {
        str = @"child3";
    }
    return [NSString stringWithFormat:@"%@ %p", str, view];
}
//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch
//{
//    NSLog(@"shouldReceiveTouch ");
//    return YES;
//}

//- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
//{
//    NSLog(@"main shouldRecognizeSimultaneouslyWithGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
//    return YES;
//}
/*
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRequireFailureOfGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
{
    NSLog(@"shouldRequireFailureOfGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
    return NO;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
{
    NSLog(@"shouldBeRequiredToFailByGestureRecognizer: %@ %@", gestureRecognizer.name, otherGestureRecognizer.name);
    return NO;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveEvent:(UIEvent *)event
{
    NSLog(@"%@ gestureRecognizerShouldReceiveEvent: %@", [self viewName:gestureRecognizer.view], gestureRecognizer.name);
//    [event.allTouches enumerateObjectsUsingBlock:^(UITouch * _Nonnull obj, BOOL * _Nonnull stop) {
//        NSLog(@"Touch: %@, touch.gestureRecognizer: %@", obj, obj.gestureRecognizers);
//    }];
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(nonnull UITouch *)touch
{
    NSLog(@"%@ gestureRecognizerShouldReceiveTouch: %@", [self viewName:gestureRecognizer.view], gestureRecognizer.name);
//    NSLog(@"Touch: %@, touch.gestureRecognizer: %@", touch, touch.gestureRecognizers);
    return YES;
}
*/
- (void)onMainGes:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Main");
}

- (void)onParentGes1:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Parent1");


//    NSLog(@"tap parent View 1 : %d",ges.state);
//    if (ges.state == UIGestureRecognizerStateBegan) {
//        NSLog(@"开始按压");
//    } else if (ges.state == UIGestureRecognizerStateEnded || ges.state == UIGestureRecognizerStateCancelled || ges.state == UIGestureRecognizerStateFailed) {
//        NSLog(@"结束按压");
//    }
}
- (void)onParentGes2:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Parent2");
}
//- (void)tapParentGes2:(UIGestureRecognizer *)ges
//{
//    NSLog(@"tap parent View 2 : %d",ges.state);
//    if (ges.state == UIGestureRecognizerStateBegan) {
//        NSLog(@"开始按压");
//    } else if (ges.state == UIGestureRecognizerStateEnded || ges.state == UIGestureRecognizerStateCancelled || ges.state == UIGestureRecognizerStateFailed) {
//        NSLog(@"结束按压");
//    }
//}

- (void)onChildGes:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Child1");
//    [self.parentView invalidateIntrinsicContentSize];
//    [self.parentView setNeedsLayout];
//    [self.parentView layoutIfNeeded];
}

- (void)onChild2Ges:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Child2");
}

- (void)onChild3Ges:(UIGestureRecognizer *)ges
{
    NSLog(@"tap action gesture Child3");
}

- (void)childTapAction
{
    NSLog(@"tap action - tap child");
}

- (void)parentTapAction
{
    NSLog(@"tap action - tap parent");
}

- (void)buttonGesture
{
    NSLog(@"tap action gesture button!!!!!!");
}

- (void)buttonAction
{
    NSLog(@"tap action button!!!!!!");
}

@end
