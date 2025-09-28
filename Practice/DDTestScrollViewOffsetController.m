//
//  DDTestScrollViewOffsetController.m
//  Practice
//
//  Created by ByteDance on 2024/1/15.
//

#import "DDTestScrollViewOffsetController.h"
#import <UIKit/UIKit.h>

@interface DDTestScrollViewOffsetController () <UIScrollViewDelegate>
@property (nonatomic, strong) UIScrollView *scrollView;
@end

@implementation DDTestScrollViewOffsetController

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    NSLog(@"scrollViewDidScroll %f", scrollView.contentOffset.x);
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    NSLog(@"scrollViewDidEndScrollingAnimation %f", scrollView.contentOffset.x);
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self setupUI];
}

- (void)setupUI {
    
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 300, 20)];
    label.backgroundColor = [UIColor yellowColor];
    label.text = @"testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttest";
    label.textColor = [UIColor blackColor];
    
    UIScrollView *scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(100, 100, 200, 50)];
    scrollView.backgroundColor = [UIColor redColor];
    [scrollView addSubview:label];
    scrollView.delegate = self;
    [self.view addSubview:scrollView];
    
    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(100, 200, 50, 30)];
    button.backgroundColor = [UIColor whiteColor];
    [button setTitle:@"custom" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button addTarget:self action:@selector(scrollToStart)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button];
    
    UIButton *button1 = [[UIButton alloc] initWithFrame:CGRectMake(200, 200, 50, 30)];
    button1.backgroundColor = [UIColor whiteColor];
    [button1 setTitle:@"custom" forState:UIControlStateNormal];
    [button1 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button1 addTarget:self action:@selector(scrollToEnd)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button1];
    
    UIButton *buttonv2 = [[UIButton alloc] initWithFrame:CGRectMake(100, 300, 50, 30)];
    buttonv2.backgroundColor = [UIColor whiteColor];
    [buttonv2 setTitle:@"custom" forState:UIControlStateNormal];
    [buttonv2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [buttonv2 addTarget:self action:@selector(scrollToStartV2)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:buttonv2];
    
    UIButton *button1v2 = [[UIButton alloc] initWithFrame:CGRectMake(200, 300, 50, 30)];
    button1v2.backgroundColor = [UIColor whiteColor];
    [button1v2 setTitle:@"custom" forState:UIControlStateNormal];
    [button1v2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button1v2 addTarget:self action:@selector(scrollToEndV2)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button1v2];
    
    
    UIButton *button2 = [[UIButton alloc] initWithFrame:CGRectMake(100, 400, 50, 30)];
    button2.backgroundColor = [UIColor whiteColor];
    [button2 setTitle:@"no" forState:UIControlStateNormal];
    [button2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button2 addTarget:self action:@selector(scrollToStartNoAnimation)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button2];
    
    UIButton *button3 = [[UIButton alloc] initWithFrame:CGRectMake(200, 400, 50, 30)];
    button3.backgroundColor = [UIColor whiteColor];
    [button3 setTitle:@"no" forState:UIControlStateNormal];
    [button3 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button3 addTarget:self action:@selector(scrollToEndNoAnimation)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button3];
    
    UIButton *button4 = [[UIButton alloc] initWithFrame:CGRectMake(100, 500, 50, 30)];
    button4.backgroundColor = [UIColor whiteColor];
    [button4 setTitle:@"default" forState:UIControlStateNormal];
    [button4 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button4 addTarget:self action:@selector(scrollToStartWithDefaultAnimation)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button4];
    
    UIButton *button5 = [[UIButton alloc] initWithFrame:CGRectMake(200, 500, 50, 30)];
    button5.backgroundColor = [UIColor whiteColor];
    [button5 setTitle:@"default" forState:UIControlStateNormal];
    [button5 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button5 addTarget:self action:@selector(scrollToEndWithDefaultAnimation)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button5];
    
    UIButton *button6 = [[UIButton alloc] initWithFrame:CGRectMake(100, 600, 50, 30)];
    button6.backgroundColor = [UIColor whiteColor];
    [button6 setTitle:@"both" forState:UIControlStateNormal];
    [button6 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button6 addTarget:self action:@selector(scrollToStartWithBothAnimationDelay)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button6];
    
    UIButton *button7 = [[UIButton alloc] initWithFrame:CGRectMake(200, 600, 50, 30)];
    button7.backgroundColor = [UIColor whiteColor];
    [button7 setTitle:@"both" forState:UIControlStateNormal];
    [button7 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button7 addTarget:self action:@selector(scrollToEndWithBothAnimationDelay) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button7];
    
    UIButton *button8 = [[UIButton alloc] initWithFrame:CGRectMake(200, 700, 100, 30)];
    button8.backgroundColor = [UIColor whiteColor];
    [button8 setTitle:@"foo" forState:UIControlStateNormal];
    [button8 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button8 addTarget:self action:@selector(foo) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button8];
    
    self.scrollView = scrollView;
    
    //    UIView *view1 = [[UIView alloc] initWithFrame:CGRectMake(100, 600, 50, 30)];
    //    view1.backgroundColor = [UIColor redColor];
    //    UIGestureRecognizer *tap1 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickView1)];
    //    [view1 addGestureRecognizer:tap1];
    //    [self.view addSubview:view1];
    //
    //    UIView *view2 = [[UIView alloc] initWithFrame:CGRectMake(200, 600, 50, 30)];
    //    view2.backgroundColor = [UIColor redColor];
    //    UIGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickView2)];
    //    [view2 addGestureRecognizer:tap2];
    //    [self.view addSubview:view2];
}

//- (void)clickView1
//{
//    NSLog(@"clickView1");
//}
//
//- (void)clickView2
//{
//    NSLog(@"clickView2");
//}

- (void)scrollToStart {
    [self scrollWithCustomAnimation:0];
}

- (void)scrollToEnd {
    [self scrollWithCustomAnimation:200];
}

- (void)scrollToStartV2 {
    [self scrollWithCustomAnimationV2:0];
}

- (void)scrollToEndV2 {
    [self scrollWithCustomAnimationV2:200];
}

- (void)scrollToStartNoAnimation {
    [self scrollWithoutAnimation:0];
}

- (void)scrollToEndNoAnimation {
    [self scrollWithoutAnimation:200];
}

- (void)scrollToStartWithDefaultAnimation {
    [self scrollWithDefaultAnimation:0];
}

- (void)scrollToEndWithDefaultAnimation {
    [self scrollWithDefaultAnimation:200];
}

- (void)scrollToStartWithBothAnimation {
    [self scrollWithBothAnimation:0];
}

- (void)scrollToEndWithBothAnimation {
    [self scrollWithBothAnimation:200];
}

- (void)foo
{
    [self scrollWithoutAnimation:200];
    [self scrollWithCustomAnimation:200];
}

- (void)scrollWithCustomAnimation:(CGFloat)x
{
    /// 先no animation to A再custom 5s to A: 无动画
    /// 先custom 5s to A再no animation to B: 如果两个动画的目标位置一致，正常执行custom动画，5s滚动到目标位置A；如果两个动画的目标位置不同，则5s会有回弹然后继续保持动画效果滚动到B
    /// 先custom 5s to A再default animation to B: 如果两个动画的目标位置一致，正常执行custom动画，5s滚动到目标位置A；如果两个动画的目标位置不同，则5s会有回弹然后继续保持动画效果滚动到B
    [UIView animateWithDuration:5 animations:^{
        NSLog(@"ddtest scroll start");
        [self.scrollView setContentOffset:CGPointMake(x, 0) animated:NO];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest scroll end");
    }];
}

- (void)scrollWithCustomAnimationV2:(CGFloat)x
{
    [UIView animateWithDuration:5 animations:^{
        NSLog(@"ddtest scroll start");
        self.scrollView.contentOffset = CGPointMake(x, 0);
    } completion:^(BOOL finished) {
        NSLog(@"ddtest scroll end");
    }];
}

- (void)scrollWithoutAnimation:(CGFloat)x
{
    [self.scrollView setContentOffset:CGPointMake(x, 0) animated:NO];
}

- (void)scrollWithDefaultAnimation:(CGFloat)x
{
    NSLog(@"ddtest scroll start");
    [self.scrollView setContentOffset:CGPointMake(x, 0) animated:YES];
    NSLog(@"ddtest scroll end");
}

- (void)scrollWithBothAnimation:(CGFloat)x
{
    /// 和[self.scrollView setContentOffset:CGPointMake(x, 0) animated:YES];效果一样
    /// duration不生效 如果想要动画时长生效，必须把animated设为NO
    [UIView animateWithDuration:5 animations:^{
        NSLog(@"ddtest scroll start");
        [self.scrollView setContentOffset:CGPointMake(x, 0) animated:YES];
    } completion:^(BOOL finished) {
        NSLog(@"ddtest scroll end");
    }];
}

- (void)scrollToEndWithBothAnimationDelay
{
    [self scrollWithBothAnimation:200];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self scrollWithBothAnimation:200];
    });
}

- (void)scrollToStartWithBothAnimationDelay
{
    [self scrollWithBothAnimation:0];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self scrollWithBothAnimation:0];
    });
}
@end
