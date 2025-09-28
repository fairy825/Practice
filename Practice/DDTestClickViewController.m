//
//  DDTestClickViewController.m
//  Practice
//
//  Created by ByteDance on 2024/4/22.
//

#import "DDTestClickViewController.h"

@interface DDTestClickViewController ()

@end

@implementation DDTestClickViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self setupUI];
}

- (void)action1
{
    NSLog(@"1");
}

- (void)action2
{
    NSLog(@"2");
}

- (void)setupUI
{
    UIView *parentView1 = [[UIView alloc] initWithFrame:CGRectMake(100, 100, 200, 200)];
    [self.view addSubview:parentView1];
    parentView1.backgroundColor = [UIColor redColor];
    UITapGestureRecognizer *ges1 = [[UITapGestureRecognizer alloc] init];
    [parentView1 addGestureRecognizer:ges1];
    [ges1 addTarget:self action:@selector(action1)];
    [ges1 addTarget:self action:@selector(action1)];

    UIButton *btn = [[UIButton alloc] initWithFrame:CGRectMake(300, 100, 200, 200)];
    [btn setTitle:@"button" forState:UIControlStateNormal];
    [btn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.view addSubview:btn];
    btn.backgroundColor = [UIColor greenColor];
    [btn addTarget:self action:@selector(action2) forControlEvents:UIControlEventTouchUpInside];
    [btn addTarget:self action:@selector(action2) forControlEvents:UIControlEventTouchUpInside];
    
//    [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapParentGes1:)];
//    parentGes1.minimumPressDuration = 0.f;
//    parentGes1.cancelsTouchesInView = NO;
//    parentGes1.delegate = self;
//    [parentView1 addGestureRecognizer:parentGes1];
//    [self.view addSubview:parentView1];
//
//    UIView *childView = [[UIView alloc] initWithFrame:CGRectMake(20, 20, 50, 50)];
//    childView.backgroundColor = [UIColor yellowColor];
//    UITapGestureRecognizer *ges = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapChildView)];
//    [childView addGestureRecognizer:ges];
//    [parentView1 addSubview:childView];

//    UIView *parentView2 = [[UIView alloc] initWithFrame:CGRectMake(100, 400, 200, 200)];
//    parentView2.tag = 1002;
//    parentView2.backgroundColor = [UIColor redColor];
//    UILongPressGestureRecognizer *parentGes2 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(tapParentGes2:)];
//    parentGes2.delegate = self;
//    parentGes2.minimumPressDuration = 0.f;
//    parentGes2.cancelsTouchesInView = NO;
//    [parentView2 addGestureRecognizer:parentGes2];
//    [self.view addSubview:parentView2];
    
//    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(20, 100, 50, 50)];
//    button.backgroundColor = [UIColor yellowColor];
//    [button setTitle:@"button" forState:UIControlStateNormal];
//    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
//    [button addTarget:self action:@selector(buttonAction)  forControlEvents:UIControlEventTouchUpInside];
//    [parentView1 addSubview:button];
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
