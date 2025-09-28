//
//  DDTestLayoutViewController.m
//  Practice
//
//  Created by ByteDance on 2023/11/23.
//

#import "DDTestLayoutViewController.h"
#import <KVOController/KVOController.h>

@interface DDTestLayoutParentView : UIView
@property (nonatomic, strong) UILabel *label;
- (void)updateLabelFrameByFrame;
- (void)updateLabelFrameBySizeToFit;

@end

@implementation DDTestLayoutParentView

- (void)layoutSubviews
{
    NSLog(@"ddtest parentView layoutSubviews");
    [super layoutSubviews];
    [self updateLabelFrameBySizeToFit];
    [self updateLabelFrameByFrame];
//    NSLog(@"ddtest parentView layoutSubviews label.width: %f", self.label.frame.size.width);
}

- (void)updateLabelFrameByFrame
{
    CGRect frame = self.label.frame;
    self.label.frame = CGRectMake(frame.origin.x, frame.origin.y, 200,self.label.frame.size.height);
    NSLog(@"ddtest update label text label.width: %.2f", self.label.frame.size.width);
}

- (void)updateLabelFrameBySizeToFit
{
//    self.label.text = @"update label text";
    [self.label sizeToFit];
    NSLog(@"ddtest update label text label.width: %.2f", self.label.frame.size.width);
}

@end


@interface DDTestAnimationParentView : UIView
@property (nonatomic, strong) UIView *childView;
@property (nonatomic, strong) UIScrollView *scrollView;

@end

@implementation DDTestAnimationParentView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.clipsToBounds = NO;

//        self.childView = [UIView new];
//        self.childView.frame = CGRectMake(10, 10, 50, 50);
//        self.childView.backgroundColor = [UIColor greenColor];
//        [self addSubview:self.childView];
        self.scrollView = [UIScrollView new];
        self.scrollView.clipsToBounds = NO;
        self.scrollView.backgroundColor = [UIColor greenColor];
        
        self.scrollView.frame = CGRectMake(0, 0, 300, 50);
        self.scrollView.contentSize = CGSizeMake(500, 50);
        [self addSubview:self.scrollView];
        UILabel *label = [UILabel new];
        label.backgroundColor = [UIColor yellowColor];
        label.textColor = [UIColor blackColor];
        label.text = @"abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz";
        [label sizeToFit];
        [self.scrollView addSubview:label];

    }
    return self;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
//    self.childView.frame = CGRectMake(0, 0, self.bounds.size.width / 2, self.bounds.size.height / 2);
//    self.scrollView.frame = CGRectMake(0, 0, self.bounds.size.width / 2, self.bounds.size.height / 2);
//    self.scrollView.contentSize = CGSizeMake(500, 100);
}

@end

@interface DDTestLayoutViewController ()
@property (nonatomic, strong) DDTestLayoutParentView *parentView;
@property (nonatomic, strong) DDTestAnimationParentView *animationView;

@end

@implementation DDTestLayoutViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI5];
}

- (void)setupUI5
{
    CALayer *maskLayer = [CALayer layer];
    maskLayer.bounds = CGRectMake(-100, 100, 200, 200);
    maskLayer.position = CGPointMake(100, 100);
    maskLayer.backgroundColor = [UIColor greenColor].CGColor;
//    maskLayer.cornerRadius = 50;
    
    self.view.backgroundColor = [UIColor redColor];
//    CALayer *layer = [[CALayer alloc] init];
//    layer.frame = CGRectMake(0, 0, 200, 200);
//    layer.backgroundColor = [UIColor redColor].CGColor;
//    layer.mask = maskLayer;
    self.view.layer.mask = maskLayer;
}

- (void)setupUI4
{
    DDTestAnimationParentView *view = [DDTestAnimationParentView new];
//    view.backgroundColor = [UIColor redColor];
    view.frame = CGRectMake(100, 100, 300, 50);
    [self.view addSubview:view];
    self.animationView = view;
    self.view.layer;
    // Do any additional setup after loading the view.
    [self.KVOController observe:self.animationView.scrollView keyPath:@"contentOffset" options:NSKeyValueObservingOptionInitial | NSKeyValueObservingOptionOld | NSKeyValueObservingOptionNew block:^(id _Nullable observer, id _Nonnull object, NSDictionary<NSString *, id> *_Nonnull change) {
        CGPoint offset = [change[@"new"] CGPointValue];
        NSLog(@"contentOffset = %f", offset.x);
    }];
    [self setupUI3];
}

- (void)setupUI3
{
//    DDTestAnimationParentView *view = [DDTestAnimationParentView new];
////    view.backgroundColor = [UIColor redColor];
//    view.frame = CGRectMake(100, 100, 414, 100);
//    [self.view addSubview:view];
//    self.animationView = view;
//    [view.scrollView setContentOffset:CGPointMake(100, 0) animated:NO];
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [view.scrollView setContentOffset:CGPointMake(200, 0) animated:NO];
//
//    });
        [UIView animateWithDuration:3 delay:3 options:UIViewAnimationOptionCurveLinear
                         animations:^{
//            view.frame = CGRectMake(100, 100, 200, 200);
            CGRect animationViewFrame = self.animationView.frame;
            CGRect scrollViewFrame = self.animationView.scrollView.frame;
            self.animationView.frame = CGRectMake(150, self.animationView.frame.origin.y, 250, 50);
            self.animationView.scrollView.frame = CGRectMake(0, 0, 250, 50);
            [self.animationView.scrollView setContentOffset:CGPointMake(100, 0) animated:YES];
//            CADisplayLink *displayLink = [CADisplayLink displayLinkWithTarget:self selector:@selector(handleDisplayLink)];
//            [displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
     }
                         completion:^(BOOL finished){}];
}

//- (void)handleDisplayLink
//{
//    NSLog(@"contentOffset = %f", self.animationView.scrollView.contentOffset.x);
//}

- (void)setupUI2
{
    UIView *a = [[UIView alloc] initWithFrame:CGRectMake(100, 200, 50, 70)];
    a.backgroundColor = [UIColor redColor];
    [self.view addSubview:a];
    UIView *b = [[UIView alloc] initWithFrame:CGRectMake(10, 0, 30, 70)];
    b.backgroundColor = [UIColor greenColor];
    [a addSubview:b];
    CGRect res1 = [b convertRect:b.frame toView:self.view];
    NSLog(@"rect1 = %f, %f, %f, %f", res1.origin.x, res1.origin.y, res1.size.width, res1.size.height);
    
    CGRect res2 = [b convertRect:b.bounds toView:self.view];
    NSLog(@"rect2 = %f, %f, %f, %f", res2.origin.x, res2.origin.y, res2.size.width, res2.size.height);
    
    CGRect res3 = [b.superview convertRect:b.frame toView:self.view];
    NSLog(@"rect3 = %f, %f, %f, %f", res3.origin.x, res3.origin.y, res3.size.width, res3.size.height);
    
    CGRect res4 = [b.superview convertRect:b.bounds toView:self.view];
    NSLog(@"rect4 = %f, %f, %f, %f", res4.origin.x, res4.origin.y, res4.size.width, res4.size.height);
}

- (void)setupUI
{
    DDTestLayoutParentView *parentView = [[DDTestLayoutParentView alloc] initWithFrame:CGRectMake(100, 100, 300, 300)];
    parentView.backgroundColor = [UIColor redColor];
    self.parentView = parentView;
    [self.view addSubview:parentView];

    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(20, 0, 10, 20)];
    label.backgroundColor = [UIColor yellowColor];
    label.text = @"test";
    label.textColor = [UIColor blackColor];
    NSLog(@"ddtest setupUI label.width: %.2f", label.frame.size.width);

    self.parentView.label = label;
    [parentView addSubview:label];

    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(50, 200, 50, 30)];
    button.backgroundColor = [UIColor whiteColor];
    [button setTitle:@"click!!" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button addTarget:self action:@selector(buttonAction)  forControlEvents:UIControlEventTouchUpInside];
    [parentView addSubview:button];
}

- (void)buttonAction
{
    NSLog(@"==========ddtest buttonAction============");
    self.parentView.label.text = @"update label text";
//    [self.parentView updateLabelFrameByFrame];
    [self.parentView setNeedsLayout];
    [self.parentView layoutIfNeeded];
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
