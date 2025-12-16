//
//  DDTestAnimationViewController.m
//  Practice
//
//  Created by ByteDance on 2024/11/14.
//

#import "DDTestAnimationViewController.h"
#import <pop/POP.h>

@interface DDTestAnimationView : UIView

@end

@implementation DDTestAnimationView

- (void)layoutSubviews
{
    [super layoutSubviews];
}

- (void)setFrame:(CGRect)frame
{
    [super setFrame:frame];
}

- (void)setAlpha:(CGFloat)alpha
{
    [super setAlpha:alpha];
    NSLog(@"DDTestAnimationView setAlpha %f", alpha);
}

@end


@interface DDTestAnimationViewController ()
@property(nonatomic, strong) UILabel *label;
@property(nonatomic, strong) UILabel *label2;
@property(nonatomic, strong) UILabel *label3;
@property(nonatomic, strong) UILabel *label4;
@property(nonatomic, strong) UIView *animationView;
@property(nonatomic, strong) UIView *animationView2;
@property(nonatomic, strong) UIView *testView;
@property(nonatomic, assign) BOOL isLabelYellow;
@property(nonatomic, assign) BOOL isYellow;
@property(nonatomic, assign) BOOL isYellow2;

@end

@implementation DDTestAnimationViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.isLabelYellow = YES;
    self.isYellow = YES;
    self.isYellow2 = YES;
    
    UILabel *label = [UILabel new];
//    label.tintColor = [UIColor yellowColor];
    label.textColor = [UIColor yellowColor];
    label.text = @"abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz";
    [label sizeToFit];
    self.label = label;
    label.frame = CGRectMake(100, 500, label.frame.size.width, label.frame.size.height);
    [self.view addSubview:label];
    
    UILabel *label2 = [UILabel new];
//    label.tintColor = [UIColor yellowColor];
    label2.textColor = [UIColor yellowColor];
    label2.text = @"abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz";
    [label2 sizeToFit];
    self.label2 = label2;
    label2.frame = CGRectMake(100, 550, label.frame.size.width, label.frame.size.height);
    [self.view addSubview:label2];
    
    UILabel *label3 = [UILabel new];
//    label.tintColor = [UIColor yellowColor];
    label3.textColor = [UIColor yellowColor];
    label3.text = @"abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz";
    [label3 sizeToFit];
    self.label3 = label3;
    label3.frame = CGRectMake(100, 600, label.frame.size.width, label.frame.size.height);
    [self.view addSubview:label3];
    
    UILabel *label4 = [UILabel new];
//    label.tintColor = [UIColor yellowColor];
    label4.textColor = [UIColor yellowColor];
    label4.text = @"abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz";
    [label4 sizeToFit];
    self.label4 = label4;
    label4.frame = CGRectMake(100, 650, label.frame.size.width, label.frame.size.height);
    [self.view addSubview:label4];

    DDTestAnimationView *view = [DDTestAnimationView new];
    view.backgroundColor = [UIColor yellowColor];
    view.frame = CGRectMake(100, 100, 100, 100);
    self.animationView = view;
    self.animationView.tintColor = [UIColor yellowColor];
    self.animationView.layer.shadowOffset = CGSizeMake(0, 10);
    self.animationView.layer.shadowRadius = 10.f;
    self.animationView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.animationView.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:self.animationView.bounds cornerRadius:5].CGPath;
//    [self.view addSubview:view];
    
    UIView *view2 = [UIView new];
    view2.backgroundColor = [UIColor yellowColor];
    view2.frame = CGRectMake(300, 100, 100, 100);
    self.animationView2 = view2;
    self.animationView2.layer.shadowOffset = CGSizeMake(0, 10);
    self.animationView2.layer.shadowRadius = 10.f;
    self.animationView2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.animationView2.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:self.animationView.bounds cornerRadius:5].CGPath;
    [self.view addSubview:view2];
    
    UIButton *button = [UIButton new];
    [button setTitle:@"animation" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor yellowColor];
    button.frame = CGRectMake(100, 400, 50, 50);
    [button addTarget:self action:@selector(tryToEnableBeforeAnimation) forControlEvents:UIControlEventTouchDown];
    [self.view addSubview:button];
    
    UIButton *button2 = [UIButton new];
    [button2 setTitle:@"animation" forState:UIControlStateNormal];
    [button2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    button2.backgroundColor = [UIColor yellowColor];
    button2.frame = CGRectMake(200, 400, 50, 50);
    [button2 addTarget:self action:@selector(tryToUpdateAlpha) forControlEvents:UIControlEventTouchDown];
    [self.view addSubview:button2];
}

- (void)doTransition
{
    self.isLabelYellow = !self.isLabelYellow;
    [UIView transitionWithView:self.label duration:3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        NSLog(@"ddtest tabitem color animation start");
        self.label.textColor = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest tabitem color animation end");
    }];
    
    [UIView transitionWithView:self.label2 duration:3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        NSLog(@"ddtest tabitem color animation start");
        self.label2.textColor = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest tabitem color animation end");
    }];
    
    [UIView transitionWithView:self.label3 duration:3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        NSLog(@"ddtest tabitem color animation start");
        self.label3.textColor = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest tabitem color animation end");
    }];
    
    [UIView transitionWithView:self.label4 duration:3 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
        NSLog(@"ddtest tabitem color animation start");
        self.label4.textColor = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest tabitem color animation end");
    }];
}

- (void)updateFrameWithAnimationTwice
{
    CGFloat addWidth = 100;
    CGFloat addHeight = 100;
    [UIView animateWithDuration:3 animations:^{
//        self.animationView.frame = CGRectMake(self.animationView.frame.origin.x - addWidth/2, self.animationView.frame.origin.y, self.animationView.frame.size.width + addWidth, self.animationView.frame.size.height);
        self.animationView.frame = self.animationView.frame;
    }];
    [UIView animateWithDuration:3 animations:^{
        self.animationView.frame = CGRectMake(self.animationView.frame.origin.x, self.animationView.frame.origin.y - addHeight/2, self.animationView.frame.size.width, self.animationView.frame.size.height + addHeight);
    }];
    [self.animationView setNeedsLayout];
    [self.animationView layoutIfNeeded];
}

- (void)transitionWithA:(UIView *)view1 B:(UIView *)view2
{
    [CATransaction begin];
//    [CATransaction setAnimationDuration:5];
    [CATransaction setCompletionBlock:^{
//        [view1 removeFromSuperview];
        view2.alpha = 1;
        [view2.layer removeAnimationForKey:@"cornerToggleAnimation"];
//        NSLog(@"");
    }];
    view2.alpha = 0;
//    [self toggleCornerView:view1 show:NO duration:5 beginTime:0];
    // group内的.beginTime = CACurrentMediaTime()，默认以group的beginTime为基准；所以组合动画中的子动画设置.beginTime的时候，不要再次取CACurrentMediaTime。
    NSTimeInterval beginTime = CACurrentMediaTime() +2;
    [self toggleCornerView:view2 show:YES duration:5 beginTime:beginTime];
    [CATransaction commit];
}

- (void)startFrameAnimation
{
    [UIView animateWithDuration:5 animations:^{
        self.animationView.frame = CGRectMake(self.animationView.frame.origin.x, self.animationView.frame.origin.y, self.animationView.frame.size.width + 100, self.animationView.frame.size.height);
    }];
}

- (void)doPopAnimation
{
    self.isLabelYellow = !self.isLabelYellow;
    POPSpringAnimation *fontSizeSpringAnimation = [POPSpringAnimation animation];
    fontSizeSpringAnimation.property = [POPAnimatableProperty propertyWithName:kPOPLabelTextColor];
    fontSizeSpringAnimation.toValue = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
//    fontSizeSpringAnimation.duration = 3.f;
    //    if (self.titleAnimationStyle == TikTokFeedTabItemTitleAnimationStyleScale) {
//    fontSizeSpringAnimation.springBounciness = 0.0f;
//    fontSizeSpringAnimation.springSpeed = AWEGetABTestDoubleValue(dd_animation_test_spring_speed);
    //    } else {
    //        fontSizeSpringAnimation.springBounciness = 18.0f;
    //    }
    [self.label pop_addAnimation:fontSizeSpringAnimation forKey:@"labelSizeAnimation"];
}

- (void)doPopAnimation2
{
    self.isLabelYellow = !self.isLabelYellow;
    POPBasicAnimation *fontSizeSpringAnimation = [POPBasicAnimation animation];
    fontSizeSpringAnimation.property = [POPAnimatableProperty propertyWithName:kPOPLabelTextColor];
    fontSizeSpringAnimation.toValue = nil;
    fontSizeSpringAnimation.duration = 3.f;
    fontSizeSpringAnimation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    //    if (self.titleAnimationStyle == TikTokFeedTabItemTitleAnimationStyleScale) {
//    fontSizeSpringAnimation.springBounciness = 0.0f;
//    fontSizeSpringAnimation.springSpeed = AWEGetABTestDoubleValue(dd_animation_test_spring_speed);
    //    } else {
    //        fontSizeSpringAnimation.springBounciness = 18.0f;
    //    }
    [self.label pop_addAnimation:fontSizeSpringAnimation forKey:@"labelSizeAnimation"];
}

- (void)toggleCornerView:(UIView *)cornerView show:(BOOL)show duration:(NSTimeInterval)duration beginTime:(CFTimeInterval)beginTime
{
    if (!cornerView) {
        return;
    }
//    if (show) {
//        NSLog(@"ddtest corner replace animation start showview: %p alpha: %f", cornerView, cornerView.alpha);
//    } else {
//        NSLog(@"ddtest corner replace animation start hideview: %p alpha: %f", cornerView, cornerView.alpha);
//    }

    static NSString *animationKey = @"cornerToggleAnimation";

    [cornerView.layer removeAnimationForKey:animationKey];
    /// alpha
    CABasicAnimation *alphaAnimation = [CABasicAnimation animationWithKeyPath:@"opacity"];
    alphaAnimation.fromValue = show ? @(0) : @(1);
    alphaAnimation.toValue = show ? @(1) : @(0);
    /// scale
    CABasicAnimation *scaleAnimation = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    scaleAnimation.fromValue = show ? @(0.5) : @(1);
    scaleAnimation.toValue = show ? @(1) : @(0.5);
    
    CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
    animationGroup.animations = @[alphaAnimation, scaleAnimation];
    animationGroup.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animationGroup.duration = duration;
    animationGroup.beginTime = beginTime;
    animationGroup.removedOnCompletion = NO;
    animationGroup.fillMode = kCAFillModeForwards;
    
    [cornerView.layer addAnimation:animationGroup forKey:animationKey];
}

// 如果视图已经在alpha to A动画之中，此时set alpha to A不会让视图立刻透明，不会影响alpha动画
- (void)tryToDisturbAlphaAnimation
{
    [UIView animateWithDuration:5 animations:^{
        NSLog(@"animation start");
        self.animationView.alpha = 0;
    } completion:^(BOOL finished) {
        NSLog(@"animation end");
        self.animationView.alpha = 1;
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        NSLog(@"animation disturb");
        self.isYellow = !self.isYellow;
        self.animationView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
        self.animationView.alpha = 0;
    });
}

- (void)tryToUpdateAlpha
{
    NSLog(@"tryToUpdateAlpha before: %f",self.testView.alpha);
    self.testView.alpha = 0.5;
    NSLog(@"tryToUpdateAlpha after: %f",self.testView.alpha);
}

- (void)tryToEnableBeforeAnimation
{
    DDTestAnimationView *view = [[DDTestAnimationView alloc] initWithFrame:self.animationView.frame];
    view.backgroundColor = [UIColor greenColor];
    self.testView = view;
    [self.view addSubview:view];
    
    [self transitionWithA:nil B:view];
//    NSLog(@"tryToEnableBeforeAnimation");
//    static NSString *animationGroupKey = @"themeDidChangeAnimation";
//    [self.animationView.layer removeAnimationForKey:animationGroupKey];
//    self.animationView.alpha = 1;
//    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"opacity"];
//    animation.fromValue = self.isYellow ? @0 : @1;
//    animation.toValue = self.isYellow ? @1 : @0;
//    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
//    animation.duration = 3;
//    animation.removedOnCompletion = NO;
//    animation.fillMode = kCAFillModeForwards;
//    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
//    
//    self.isYellow = !self.isYellow;
}

- (void)updateTintColor
{
    NSLog(@"updateTintColor");
    self.isLabelYellow = !self.isLabelYellow;
    [UIView animateWithDuration:10 animations:^{
        self.label.tintColor = self.isLabelYellow ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"updateTintColor end");
    }];
}

- (void)updateColor
{
    NSLog(@"updateColor");
    self.isYellow = !self.isYellow;
    UIView *toView = [[UIView alloc] initWithFrame:self.animationView.frame];
    toView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
    toView.alpha = 0;
    [self.view addSubview:toView];
    [UIView animateWithDuration:10 animations:^{
        self.animationView.alpha = 0;
        toView.alpha = 1;
    } completion:^(BOOL finished) {
        if (finished) {
            self.animationView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
            self.animationView.alpha = 1;
            [toView removeFromSuperview];
        }
    }];
}

/// 第一次点击：self.isYellow = NO 缩小到0.5 有动画
/// 第二次点击：self.isYellow = YES 放大到1 有动画
- (void)startScaleAnimationWithCABasicAnimationFromValue
{
    NSLog(@"startScaleAnimationWithCABasicAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    animation.fromValue = self.isYellow ? @0.5 : @1;
    animation.toValue = self.isYellow ? @1 : @0.5;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
}

/// 第一次点击：self.isYellow = NO 缩小到0.5 有动画 然后立刻恢复1并不断重复1->0.5的动画
- (void)startScaleAnimationWithCABasicAnimationFromValue2
{
    NSLog(@"startScaleAnimationWithCABasicAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    animation.fromValue = self.isYellow ? @0.5 : @1;
    animation.toValue = self.isYellow ? @1 : @0.5;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    animation.repeatCount = HUGE;
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
}

/// 第一次点击：self.isYellow = NO 缩小到0.5 有动画，再放大到1 有动画
/// 第二次点击：self.isYellow = YES 立刻缩小到0.5，然后放大到1 有动画，再缩小到0.5 有动画
- (void)startScaleAnimationWithCABasicAnimationFromValue3
{
    NSLog(@"startScaleAnimationWithCABasicAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    animation.fromValue = self.isYellow ? @0.5 : @1;
    animation.toValue = self.isYellow ? @1 : @0.5;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.autoreverses = YES;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
}

/// 第一次点击：self.isYellow = NO 缩小到0.5 有动画
/// 第二次点击：self.isYellow = YES 放大到1 无动画
- (void)startScaleAnimationWithCABasicAnimation2NoFromValue
{
    NSLog(@"startScaleAnimationWithCABasicAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    animation.toValue = self.isYellow ? @1 : @0.5;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
}

/// 第一次点击：self.isYellow = NO 变透明 有动画
/// 第二次点击：self.isYellow = YES 立刻恢复不透明 无动画
/// 因为第一次点击所触发的动画不会修改view.alpha和layer.opacity，依旧为1，第一次点击仅仅是让视图的视觉效果透明，第二次点击fromValue=1 toValue=1，所以立刻恢复不透明，无动画
- (void)startAlphaAnimationWithCABasicAnimationFromValueOrigin
{
    NSLog(@"startAlphaAnimationWithCABasicAnimationFromValueOrigin");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow2 = !self.isYellow2;
    [self.animationView2.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"opacity"];
    animation.fromValue = @(self.animationView2.alpha);
    animation.toValue = self.isYellow2 ? @1 : @0;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    [self.animationView2.layer addAnimation:animation forKey:animationGroupKey];
}

/// 第一次点击：self.isYellow = NO 变透明 有动画
/// 第二次点击：self.isYellow = YES 恢复不透明 有动画
- (void)startAlphaAnimationWithCABasicAnimationFromValueOrigin2
{
    static NSInteger count = 0;
    [self p_startAlphaAnimationWithCABasicAnimationFromValueOrigin2:count];
    count++;
}

- (void)p_startAlphaAnimationWithCABasicAnimationFromValueOrigin2:(NSInteger)count
{
    NSLog(@"startAlphaAnimationWithCABasicAnimationFromValueOrigin2 count= %d", count);
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    
    [self.animationView2.layer removeAnimationForKey:animationGroupKey];

    [CATransaction begin];
//    [CATransaction setCompletionBlock:^{
//        NSLog(@"startAlphaAnimationWithCABasicAnimationFromValueOrigin2 count= %d end yellow2= %d alpha: %f", count, self.isYellow2,self.animationView2.alpha);
//        self.animationView2.alpha = self.isYellow2 ? 1 : 0;
//    }];
    self.isYellow2 = !self.isYellow2;
    NSLog(@"startAlphaAnimationWithCABasicAnimationFromValueOrigin2 count= %d set yellow2= %d", count, self.isYellow2);

//    [self.animationView2.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"opacity"];
    animation.fromValue = @(self.animationView2.alpha);
    animation.toValue = @(self.isYellow2 ? 1 : 0);
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
//    animation.removedOnCompletion = NO;
//    animation.fillMode = kCAFillModeForwards;
    
    [self.animationView2.layer addAnimation:animation forKey:animationGroupKey];
    [CATransaction commit];
}

- (void)startBackgroundColorAnimationWithUIView
{
    NSLog(@"startBackgroundColorAnimationWithUIView");
    self.isYellow2 = !self.isYellow2;
    [UIView animateWithDuration:10 animations:^{
        self.animationView2.backgroundColor = self.isYellow2 ? [UIColor yellowColor] : [UIColor redColor];
//        self.animationView2.layer.shadowOpacity = self.isYellow2 ? 0 : 1;
    }];
}

- (void)startBackgroundColorAnimationWithCABasicAnimationFromValue2
{
    NSLog(@"startBackgroundColorAnimationWithCABasicAnimationFromValue2");
    [CATransaction begin];
    [CATransaction setCompletionBlock:^{
        NSLog(@"startBackgroundColorAnimationWithCABasicAnimationFromValue2 end");
        self.animationView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
        self.animationView.layer.shadowOpacity = self.isYellow ? 0 : 1;
    }];
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"backgroundColor"];
    animation.fromValue = (id)self.animationView.backgroundColor.CGColor;
    animation.toValue = self.isYellow ? (id)[UIColor yellowColor].CGColor : (id)[UIColor redColor].CGColor;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
    [CATransaction commit];

}

- (void)startGroupAnimation:(UIView *)view yellow:(BOOL)isYellow
{
    NSLog(@"startGroupAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
//    self.isYellow = !self.isYellow;
    [view.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"backgroundColor"];
    animation.toValue = isYellow ? (id)[UIColor yellowColor].CGColor : (id)[UIColor redColor].CGColor;
    
    CABasicAnimation *animation2 = [CABasicAnimation animationWithKeyPath:@"shadowOpacity"];
    animation2.toValue = @(isYellow ? 0 : 1);
    
    CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
    animationGroup.animations = @[animation, animation2];
    animationGroup.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animationGroup.duration = 3;
    animationGroup.removedOnCompletion = NO;
    animationGroup.fillMode = kCAFillModeForwards;
    
    [view.layer addAnimation:animationGroup forKey:animationGroupKey];
}

- (void)startGroupAnimation
{
    NSLog(@"startGroupAnimation");
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"backgroundColor"];
    animation.toValue = self.isYellow ? (id)[UIColor yellowColor].CGColor : (id)[UIColor redColor].CGColor;
    
    CABasicAnimation *animation2 = [CABasicAnimation animationWithKeyPath:@"shadowOpacity"];
    animation2.toValue = @(self.isYellow ? 0 : 1);
    
    CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
    animationGroup.animations = @[animation, animation2];
    animationGroup.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animationGroup.duration = 3;
    animationGroup.removedOnCompletion = NO;
    animationGroup.fillMode = kCAFillModeForwards;
    
    [self.animationView.layer addAnimation:animationGroup forKey:animationGroupKey];
}

- (void)startBackgroundColorAnimationWithCASpringAnimation
{
    NSLog(@"startBackgroundColorAnimationWithCASpringAnimation");
    [CATransaction begin];
    [CATransaction setCompletionBlock:^{
        NSLog(@"startBackgroundColorAnimationWithCASpringAnimation end");
        self.animationView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
    }];
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow = !self.isYellow;
    [self.animationView.layer removeAnimationForKey:animationGroupKey];
    CASpringAnimation *animation = [CASpringAnimation animationWithKeyPath:@"backgroundColor"];
    animation.fromValue = (id)self.animationView.backgroundColor.CGColor;
    animation.toValue = self.isYellow ? (id)[UIColor yellowColor].CGColor : (id)[UIColor redColor].CGColor;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
    [self.animationView.layer addAnimation:animation forKey:animationGroupKey];
    [CATransaction commit];
}

- (void)startBackgroundColorAnimationWithCASpringAnimation2
{
    NSLog(@"startBackgroundColorAnimationWithCASpringAnimation2");
    [CATransaction begin];
    [CATransaction setCompletionBlock:^{
        NSLog(@"startBackgroundColorAnimationWithCASpringAnimation2 end");
        self.animationView2.backgroundColor = self.isYellow2 ? [UIColor yellowColor] : [UIColor redColor];
    }];
    static NSString *animationGroupKey = @"themeDidChangeAnimation";
    self.isYellow2 = !self.isYellow2;
    [self.animationView2.layer removeAnimationForKey:animationGroupKey];
    CASpringAnimation *animation = [CASpringAnimation animationWithKeyPath:@"backgroundColor"];
    animation.fromValue = (id)self.animationView2.backgroundColor.CGColor;
    animation.toValue = self.isYellow2 ? (id)[UIColor yellowColor].CGColor : (id)[UIColor redColor].CGColor;
    animation.timingFunction = [CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1];
    animation.duration = 3;
    animation.removedOnCompletion = NO;
    animation.fillMode = kCAFillModeForwards;
//    animation.stiffness = 639.472; //bounce 弹簧刚度
//    animation.damping = 200; // 阻尼系数
//    animation.mass = 100; // 质量
//    animation.initialVelocity = 100;
    [self.animationView2.layer addAnimation:animation forKey:animationGroupKey];
    [CATransaction commit];
}

- (void)startBackgroundColorAnimationWithCATransaction
{
    NSLog(@"startBackgroundColorAnimationWithCATransaction");
    self.isYellow = !self.isYellow;
    [CATransaction begin];
    [CATransaction setAnimationTimingFunction:[CAMediaTimingFunction functionWithControlPoints:0.42 :0 :0.58 :1]];
//    [CATransaction setAnimationDuration:3];
    [CATransaction setCompletionBlock:^{
        NSLog(@"startBackgroundColorAnimationWithCATransaction end");
    }];
    [UIView animateWithDuration:3 animations:^{
        // 虽然动画前后的alpha都是1，但是如果在animationBlock中先setalpha=0,再setalpha=1，视觉效果为alpha=0立刻生效，然后缓慢过渡到1
        self.animationView.alpha = 0;
        self.animationView.backgroundColor = self.isYellow ? [UIColor yellowColor] : [UIColor redColor];
        self.animationView.alpha = 1;
    } completion:^(BOOL finished) {
        NSLog(@"startBackgroundColorAnimationWithCATransaction backgroundColor end");
    }];
    [UIView animateWithDuration:3 animations:^{
        self.animationView.layer.shadowOpacity = self.isYellow ? 0 : 1;
    } completion:^(BOOL finished) {
        NSLog(@"startBackgroundColorAnimationWithCATransaction shadowOpacity end");
    }];
    [CATransaction commit];
}

- (void)startBackgroundColorAnimationWithCATransaction2
{
    NSLog(@"startBackgroundColorAnimationWithCATransaction");
    self.isYellow2 = !self.isYellow2;
    [CATransaction begin];
    [CATransaction setAnimationTimingFunction:[CAMediaTimingFunction functionWithControlPoints:0.25 :0 :0.25 :1]];
    [CATransaction setAnimationDuration:3];
    [CATransaction setCompletionBlock:^{
        NSLog(@"startBackgroundColorAnimationWithCATransaction end");
    }];
    [UIView animateWithDuration:3 animations:^{
        self.animationView2.backgroundColor = self.isYellow2 ? [UIColor yellowColor] : [UIColor redColor];
    } completion:^(BOOL finished) {
        NSLog(@"startBackgroundColorAnimationWithCATransaction backgroundColor end");
    }];
    [UIView animateWithDuration:3 animations:^{
        self.animationView2.layer.shadowOpacity = self.isYellow2 ? 0 : 1;
    } completion:^(BOOL finished) {
        NSLog(@"startBackgroundColorAnimationWithCATransaction shadowOpacity end");
    }];
    [CATransaction commit];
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
