//
//  DDTestAutoLayoutViewController.m
//  Practice
//
//  Created by ByteDance on 2024/7/29.
//

#import "DDTestAutoLayoutViewController.h"
#import <Masonry/Masonry.h>


@interface DDTestAutoLayoutParentView : UIView

@end

@implementation DDTestAutoLayoutParentView

- (void)layoutSubviews
{
    NSLog(@"DDTestAutoLayoutParentView layoutSubviews");
    [super layoutSubviews];
}

@end

@interface DDTestAutoLayoutChildView : UIView

@end

@implementation DDTestAutoLayoutChildView

- (void)layoutSubviews
{
    NSLog(@"DDTestAutoLayoutChildView layoutSubviews");
    [super layoutSubviews];
}

@end

@interface DDTestAutoLayoutViewController ()
@property(nonatomic, strong)UIView *animationview;
@property(nonatomic, strong)UIView *targetView;
@property(nonatomic, strong)UIView *parent;
@property(nonatomic, strong)UIView *child;
@property(nonatomic, strong)UIView *anchor;
@end

@implementation DDTestAutoLayoutViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    UIView *parent = [[UIView alloc] initWithFrame:CGRectMake(100, 100, 200, 200)];
    parent.backgroundColor = [UIColor redColor];
    self.parent = parent;
    [self.view addSubview:parent];

    UIView *anchor = [[UIView alloc] init];
    anchor.backgroundColor = [UIColor greenColor];
    self.anchor = anchor;
    [self.parent addSubview:anchor];
    [anchor mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(50);
        make.height.mas_equalTo(30);
        make.left.equalTo(self.parent).offset(10);
        make.centerY.equalTo(self.parent);
    }];
    
    UIView *child = [[UIView alloc] init];
    child.backgroundColor = [UIColor yellowColor];
    self.child = child;
    [self.parent addSubview:child];
    [child mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(100);
        make.height.mas_equalTo(100);
        make.left.equalTo(self.anchor.mas_right).offset(10);
        make.centerY.equalTo(self.anchor);
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.anchor removeFromSuperview];
        [self.parent addSubview:self.anchor];
        [self.anchor mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(50);
            make.height.mas_equalTo(30);
            make.left.equalTo(self.parent).offset(10);
            make.centerY.equalTo(self.parent);
        }];
        [self.child mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(100);
            make.height.mas_equalTo(100);
            make.left.equalTo(self.anchor.mas_right).offset(10);
            make.centerY.equalTo(self.anchor);
        }];
    });
    /*
    DDTestAutoLayoutParentView *parent = [[DDTestAutoLayoutParentView alloc] initWithFrame:CGRectMake(0, 0, 414, 896)];
    [self.view addSubview:parent];
    DDTestAutoLayoutChildView *targetView = [[DDTestAutoLayoutChildView alloc] init];
    targetView.backgroundColor = [UIColor redColor];
    self.targetView = targetView;
    [parent addSubview:targetView];
            [targetView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.width.height.equalTo(@100);
                make.left.top.equalTo(@50);
            }];
    
    [self.targetView addObserver:self forKeyPath:@"frame" options:NSKeyValueObservingOptionNew context:nil];
    
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor redColor];
    self.animationview = view;
    [parent addSubview:view];
            [view mas_makeConstraints:^(MASConstraintMaker *make) {
                make.width.height.equalTo(@100);
                make.left.equalTo(self.targetView).offset(200);
                make.top.equalTo(self.targetView);
            }];
    
    UIButton *button = [[UIButton alloc] initWithFrame:CGRectMake(50, 500, 50, 50)];
    [button setBackgroundColor:[UIColor yellowColor]];
    [button setTitle:@"alpha" forState:UIControlStateNormal];
    [button addTarget:self action:@selector(toggleAlpha) forControlEvents:UIControlEventTouchUpInside];
    [parent addSubview:button];

    UIButton *button2 = [[UIButton alloc] initWithFrame:CGRectMake(150, 500, 50, 50)];
    [button2 setBackgroundColor:[UIColor yellowColor]];
    [button2 setTitle:@"top" forState:UIControlStateNormal];
    [button2 addTarget:self action:@selector(toggleTop) forControlEvents:UIControlEventTouchUpInside];
    [parent addSubview:button2];
*/
    // Do any additional setup after loading the view.
}

//- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
//    if ([keyPath isEqualToString:@"frame"]) {
//        // Do something here when myView’s frame changes.
//        NSLog(@"observe frame changed");
//    }
//}

- (void)toggleAlpha
{
    self.animationview.alpha = !self.animationview.alpha;
}

- (void)toggleTop
{
    static CGFloat top = 100;
    top += 50;
    [self.targetView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(@(top));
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
