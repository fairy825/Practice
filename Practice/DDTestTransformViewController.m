//
//  DDTestTransformViewController.m
//  Practice
//
//  Created by ByteDance on 2025/1/6.
//

#import "DDTestTransformViewController.h"

@interface DDTestTransformViewController ()
@property (nonatomic, strong) UIView *testView;

@end

@implementation DDTestTransformViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UIView *view = [[UIView alloc] initWithFrame:CGRectMake(100, 100, 100, 100)];
    view.backgroundColor = [UIColor redColor];
    [self.view addSubview:view];
    self.testView = view;
    
    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(100, 600, 70, 30)];
    button.backgroundColor = [UIColor whiteColor];
    [button setTitle:@"alphahalf" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button addTarget:self action:@selector(alphahalf)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button];
    
    UIButton *button1 = [[UIButton alloc] initWithFrame:CGRectMake(200, 600, 70, 30)];
    button1.backgroundColor = [UIColor whiteColor];
    [button1 setTitle:@"alphafill" forState:UIControlStateNormal];
    [button1 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button1 addTarget:self action:@selector(alphafill)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button1];
    
    UIButton *button2 = [[UIButton alloc] initWithFrame:CGRectMake(300, 600, 70, 30)];
    button2.backgroundColor = [UIColor whiteColor];
    [button2 setTitle:@"toggleLayerOpaque" forState:UIControlStateNormal];
    [button2 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button2 addTarget:self action:@selector(toggleLayerOpaque)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button2];
    NSLog(@"%@", NSStringFromCGRect(self.testView.frame));

    // Do any additional setup after loading the view.
}

- (void)alphahalf
{
    NSLog(@"alphahalf");
    self.testView.alpha = 0.5;
}

- (void)alphafill
{
    NSLog(@"alphafill");
    self.testView.alpha = 1;
}

- (void)toggleLayerOpaque
{
    static BOOL opaque = NO;
    self.testView.layer.opaque = opaque;
    NSLog(@"toggleLayerOpaque %d", opaque);
    opaque = !opaque;
}

- (void)goTransform
{
    NSLog(@"goTransform before %@", NSStringFromCGRect(self.testView.frame));
    CGAffineTransform transform = CGAffineTransformMakeTranslation(0, 100);
    self.testView.transform = transform;
    NSLog(@"goTransform after %@", NSStringFromCGRect(self.testView.frame));
}

- (void)goTransformBack
{
    NSLog(@"goTransformBack before %@", NSStringFromCGRect(self.testView.frame));
    self.testView.transform = CGAffineTransformIdentity;
    NSLog(@"goTransformBack after %@", NSStringFromCGRect(self.testView.frame));
}

- (void)updateTestViewFrame
{
    NSLog(@"updateTestViewFrame before %@", NSStringFromCGRect(self.testView.frame));
    self.testView.frame = CGRectMake(self.testView.frame.origin.x, 100, self.testView.frame.size.width, self.testView.frame.size.height);
    NSLog(@"updateTestViewFrame after %@", NSStringFromCGRect(self.testView.frame));
}

- (void)updateTestViewCenter
{
    NSLog(@"updateTestViewCenter before %@", NSStringFromCGRect(self.testView.frame));
    self.testView.center = CGPointMake(self.testView.center.x, self.testView.frame.origin.y + self.testView.frame.size.height /2);
    NSLog(@"updateTestViewCenter after %@", NSStringFromCGRect(self.testView.frame));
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
