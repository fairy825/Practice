////
////  ViewController.m
////  Practice
////
////  Created by ByteDance on 2022/9/18.
////
//
//#import "ViewController.h"
#import "TestView.h"
#import <UIKit/UIKit.h>
//
//@interface ViewController ()
//
//@end
//
//@implementation ViewController
//
//- (void)viewDidLoad {
//    [super viewDidLoad];
//    // Do any additional setup after loading the view.
//    TestView *view = [[TestView alloc] init];
//    NSLog(@"intrinsicContentSize %f",view.intrinsicContentSize.width);
////    view.extendSize = CGSizeMake(400, 400);
//    view.backgroundColor = [UIColor redColor];
//    [self.view addSubview:view];
//    view.frame = CGRectMake(0, 0, 400, 400);
//    [view invalidateIntrinsicContentSize];
//    [self.view setNeedsLayout];
//    [self.view layoutIfNeeded];
////    [UIView animateWithDuration:1
////                          delay:2
////                        options:UIViewAnimationOptionCurveEaseInOut
////                     animations:^{
////        view.extendSize = CGSizeMake(100, 100);
//////        [view invalidateIntrinsicContentSize];
////        [self.view setNeedsLayout];
////        [self.view layoutIfNeeded];
////
////    }
////                     completion:nil];
//}
//
//
//@end

//测试代码
#import "ViewController.h"
#import "IntrinsicView.h"
#import <Masonry/Masonry.h>

@interface ParentView : UIView

@end

@implementation ParentView

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesBegan:touches withEvent:event];
    NSLog(@"ParentView touch began");
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesEnded:touches withEvent:event];
    NSLog(@"ParentView touch ended");
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesCancelled:touches withEvent:event];
    NSLog(@"ParentView touch cancelled");
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    NSLog(@"parentview layoutSubviews");
}

@end


@interface ChildView : UIView

@end

@implementation ChildView

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesBegan:touches withEvent:event];
    NSLog(@"ChildView touch began");
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesEnded:touches withEvent:event];
    NSLog(@"ChildView touch ended");
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesCancelled:touches withEvent:event];
    NSLog(@"ChildView touch cancelled");
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    NSLog(@"childview layoutSubviews");
}

@end

@interface MyCollectionViewCell : UICollectionViewCell
@property (nonatomic, strong) UILabel *label;
- (void)configLabel:(NSString *)text;

@end

@implementation MyCollectionViewCell
- (UILabel *)label
{
    if (!_label) {
        _label = [UILabel new];
        [self.contentView addSubview:_label];
            [self.contentView addConstraints:@[
                                        //距离superview上方220点
                                        [NSLayoutConstraint constraintWithItem:_label attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeTop multiplier:1 constant:0],
                                        //距离superview左面10点
                                        [NSLayoutConstraint constraintWithItem:_label attribute:NSLayoutAttributeBottom relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeBottom multiplier:1 constant:0],
                                        [NSLayoutConstraint constraintWithItem:_label attribute:NSLayoutAttributeLeft relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeLeft multiplier:1 constant:0],
                                        [NSLayoutConstraint constraintWithItem:_label attribute:NSLayoutAttributeRight relatedBy:NSLayoutRelationEqual toItem:self.contentView attribute:NSLayoutAttributeRight multiplier:1 constant:0],
                                        ]];
//        [_label mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.right.top.bottom.equalTo(self.contentView);
//        }];

//            make.left.mas_equalTo(self.view.mas_left).mas_offset(50);//左边相对于 self.view 的 left 偏移50个单位
//            make.right.mas_equalTo(self.view.mas_right).mas_offset(-50);//右边相对于 self.view 的 right 偏移-50个单位
//            make.top.mas_equalTo(self.view.mas_top).mas_offset(100);//顶边相对于 self.view 的 top 偏移100个单位
//            make.bottom.mas_equalTo(self.view.mas_bottom).mas_offset(-100);//底边相对于 self.view 的 bottom 偏移-100个单位
//        AWEMasMaker(_label, {
//            make.left.right.top.bottom.equalTo(self.contentView);
//        });
    }
    return _label;
}

- (void)configLabel:(NSString *)text
{
    self.label.text = text;
    [self.label sizeToFit];
}
@end

@interface ViewController ()<UICollectionViewDelegate, UICollectionViewDataSource, UIGestureRecognizerDelegate>
@property(strong, nonatomic) ParentView *parent;
@property(strong, nonatomic) ChildView *child;

@end

@implementation ViewController

-(void)viewDidLoad{
    [super viewDidLoad];
    [self testView];
//    [self testCollectionView];
//    [self testIntrinsicView];
}

-(void)testView{
    ParentView *parentView = [[ParentView alloc] initWithFrame:CGRectMake(50, 50, 200, 200)];
    parentView.backgroundColor = [UIColor redColor];
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickView)];
    tap.delegate = self;
//    UILongPressGestureRecognizer *longpress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longPressView)];
//    longpress.minimumPressDuration = 2;
    [parentView addGestureRecognizer:tap];
//    [parentView addGestureRecognizer:longpress];
    [self.view addSubview:parentView];
//    UIButton *subButton = [UIButton buttonWithType:UIButtonTypeSystem];
//    [subButton setTitle:@"click" forState:UIControlStateNormal];
//    [subButton addTarget:self action:@selector(clickBtn) forControlEvents:UIControlEventTouchUpInside];
//    subButton.frame = CGRectMake(10, 10, 50, 20);
//    [parentView addSubview: subButton];
    ChildView *subView = [[ChildView alloc] initWithFrame:CGRectMake(50, 50, 50, 50)];
    subView.backgroundColor = [UIColor blueColor];
    UITapGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clickSubView)];
    tap2.delegate = self;
    [subView addGestureRecognizer:tap2];
    [parentView addSubview:subView];
    self.parent = parentView;
    self.child = subView;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
{
    return YES;
}

-(void)clickBtn
{
    NSLog(@"gesture: click Button!");
}

-(void)clickView
{
    NSLog(@"click parent!");
    [self.parent setNeedsLayout];
    [self.parent layoutIfNeeded];
}

-(void)clickSubView
{
    NSLog(@"click child!");
    [self.child setNeedsLayout];
    [self.child layoutIfNeeded];
}

-(void)longPressView
{
    NSLog(@"gesture: longpress");
}

-(void) testCollectionView{
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.minimumInteritemSpacing = 10.f;
    layout.minimumLineSpacing = 20.f;

    UICollectionView * collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, 0, 400, 400) collectionViewLayout:layout];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.scrollEnabled = NO;
    collectionView.backgroundColor = [UIColor redColor];
    [collectionView registerClass:[MyCollectionViewCell class] forCellWithReuseIdentifier:@"kPlaceholderCellIdentifier"];

    [self.view addSubview:collectionView];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return 10;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row % 2 == 0) {
        return CGSizeMake(100, 30);
    }
    return CGSizeMake(200, 30);
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    MyCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"kPlaceholderCellIdentifier" forIndexPath:indexPath];
    cell.backgroundColor = [UIColor yellowColor];
    NSString *text = [NSString stringWithFormat:@"%ld",(long)indexPath.row];
    [cell configLabel:text];
    return cell;
}

-(void) testIntrinsicView{

    IntrinsicView *intrinsicView2 = [[IntrinsicView alloc] initWithFrame:CGRectMake(0, 0, 100, 100)];
    intrinsicView2.backgroundColor = [UIColor redColor];
    self.view.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:intrinsicView2];
//    [self.view addConstraints:@[
//                                //距离superview上方220点
//                                [NSLayoutConstraint constraintWithItem:intrinsicView2 attribute:NSLayoutAttributeTop relatedBy:NSLayoutRelationEqual toItem:self.view attribute:NSLayoutAttributeTop multiplier:1 constant:220],
//                                //距离superview左面10点
//                                [NSLayoutConstraint constraintWithItem:intrinsicView2 attribute:NSLayoutAttributeLeft relatedBy:NSLayoutRelationEqual toItem:self.view attribute:NSLayoutAttributeLeft multiplier:1 constant:10],
//                                ]];
    
    TestView *sub = [[TestView alloc] initWithFrame:CGRectMake(0, 0, 20, 20)];
    sub.backgroundColor = [UIColor yellowColor];
    sub.parent = intrinsicView2;
    self.view.translatesAutoresizingMaskIntoConstraints = NO;
    [intrinsicView2 addSubview:sub];
    
    [self performSelector:@selector(testInvalidateIntrinsic:) withObject:sub afterDelay:2];

}

-(void) testInvalidateIntrinsic:(TestView *)view{
    view.extendSize = CGSizeMake(50, 50);
//    view.frame = CGRectMake(0, 0, 200, 200);
//    [view setNeedsLayout];
//    [view layoutIfNeeded];
}
@end
