//
//  DDTestNavigationViewController.m
//  Practice
//
//  Created by ByteDance on 10/20/25.
//

#import "DDTestNavigationViewController.h"

@interface DDTestNavigationSubViewController: UIViewController

@end

@implementation DDTestNavigationSubViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blueColor];
    UIButton *button = [UIButton new];
    [button setTitle:@"dismiss" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor yellowColor];
    button.frame = CGRectMake(100, 400, 50, 50);
    [button addTarget:self action:@selector(dismissVC) forControlEvents:UIControlEventTouchDown];
    [self.view addSubview:button];
}

- (void)dismissVC
{
    [self dismissViewControllerAnimated:YES completion:^{
        NSLog(@"ddtest dismiss");
    }];
}

@end


@interface DDTestNavigationViewController () <UINavigationControllerDelegate>

@end

@implementation DDTestNavigationViewController

- (void)navigationController:(UINavigationController *)navigationController willShowViewController:(UIViewController *)viewController animated:(BOOL)animated
{
    NSLog(@"ddtest navigationController:willShowViewController");
}

- (void)navigationController:(UINavigationController *)navigationController didShowViewController:(UIViewController *)viewController animated:(BOOL)animated
{
    NSLog(@"ddtest navigationController:didShowViewController");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    UIButton *button = [UIButton new];
    [button setTitle:@"present" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor yellowColor];
    button.frame = CGRectMake(100, 400, 50, 50);
    [button addTarget:self action:@selector(presentVC) forControlEvents:UIControlEventTouchDown];
    [self.view addSubview:button];
    
    self.navigationController.delegate = self;
}

- (void)presentVC
{
    DDTestNavigationSubViewController *vc = [[DDTestNavigationSubViewController alloc] init];
    vc.navigationController.delegate = self;

    [self presentViewController:vc animated:YES completion:^{
        NSLog(@"ddtest present");
    }];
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
