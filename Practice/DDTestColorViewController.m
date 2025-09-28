//
//  DDTestColorView.m
//  Practice
//
//  Created by ByteDance on 2023/11/9.
//

#import "DDTestColorViewController.h"

CGFloat kLightProgress = 0.4;
CGFloat kImageWidth = 100;
CGFloat kImageHeight = 100;
CGFloat kImageX = 0;
CGFloat kImageY = 20;

@interface DDTestColorViewController ()
@property (nonatomic, strong) UIImageView *imageView;

@end

@implementation DDTestColorViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    [self setupUI];
}

- (void)setImageViewFrameVertical:(UIImageView *)imageView
{
    imageView.frame = CGRectMake(kImageX, kImageY, kImageWidth, kImageHeight);
    kImageX = 0;
    kImageY = kImageY + kImageHeight;
    [self.view addSubview:imageView];
}

- (void)setImageViewFrameHorizonal:(UIImageView *)imageView
{
    imageView.frame = CGRectMake(kImageX, kImageY, kImageWidth, kImageHeight);
    kImageX = kImageX + kImageWidth;
    [self.view addSubview:imageView];
}

- (void)setupUI
{
    UIImage *image = [UIImage imageNamed:@"myImage_light"];
    UIImageView *imageView = [[UIImageView alloc] initWithImage:image];
    imageView.image = image;
    [self setImageViewFrameVertical:imageView];
    self.imageView = imageView;
    [self updateImageByAlpha];
    [self updateImageByTintColor];
    [self updateImageByDouble];
}

- (UIImageView *)copyImageView
{
    UIImageView *copiedImageView = [[UIImageView alloc] initWithFrame:self.imageView.frame];
    copiedImageView.image = self.imageView.image;
    return copiedImageView;
}

// 1
- (void)updateImageByAlpha
{
    UIImageView *alphaImageView = [self copyImageView];
    alphaImageView.alpha = kLightProgress;
    [self setImageViewFrameVertical:alphaImageView];
}

// 2
- (void)updateImageByTintColor
{
    UIImageView *tintImageView1 = [self copyImageView];
    [tintImageView1.image imageWithTintColor:[UIColor redColor] renderingMode:UIImageRenderingModeAutomatic];
    [self setImageViewFrameHorizonal:tintImageView1];
    
    UIImageView *tintImageView2 = [self copyImageView];
    [tintImageView2.image imageWithTintColor:[UIColor redColor] renderingMode:UIImageRenderingModeAlwaysOriginal];
    [self setImageViewFrameHorizonal:tintImageView2];
    
    UIImageView *tintImageView3 = [self copyImageView];
    [tintImageView3.image imageWithTintColor:[UIColor redColor] renderingMode:UIImageRenderingModeAlwaysTemplate];
    [self setImageViewFrameVertical:tintImageView3];
}

// 3
- (void)updateImageByDouble
{
    UIImageView *imageView = [self copyImageView];
    imageView.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0];
    [self setImageViewFrameHorizonal:imageView];
    
    UIImageView *imageView1 = [self copyImageView];
    imageView1.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.1];
    [self setImageViewFrameHorizonal:imageView1];
    
    UIImageView *imageView2 = [self copyImageView];
    imageView2.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.3];
    [self setImageViewFrameHorizonal:imageView2];
    
    UIImageView *imageViewx = [self copyImageView];
    imageViewx.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.4];
    [self setImageViewFrameVertical:imageViewx];
    
    UIImageView *imageView3 = [self copyImageView];
    imageView3.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.5];
    [self setImageViewFrameHorizonal:imageView3];
    
    UIImageView *imageView4 = [self copyImageView];
    imageView4.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.7];
    [self setImageViewFrameHorizonal:imageView4];
    
    UIImageView *imageView5 = [self copyImageView];
    imageView5.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 0.9];
    [self setImageViewFrameHorizonal:imageView5];
    
    UIImageView *imageView6 = [self copyImageView];
    imageView6.image = [self.class ttk_imageWithFromImage:[UIImage imageNamed:@"myImage_dark"] toImage:[UIImage imageNamed:@"myImage_light"] progress: 1];
    [self setImageViewFrameHorizonal:imageView6];
}

+ (UIImage *)ttk_imageWithFromImage:(UIImage *)fromImage toImage:(UIImage *)toImage progress:(CGFloat)progress
{
    if (progress == 0.f) {
        return fromImage;
    }
    if (progress == 1.f) {
        return toImage;
    }
    CGSize size = fromImage.size;
    UIGraphicsBeginImageContextWithOptions(size, NO, 0.0f);
    [[UIColor clearColor] setFill];
    
    CGRect bounds = CGRectMake(0, 0, size.width, size.height);
    UIRectFill(bounds);
    
    [fromImage drawInRect:bounds blendMode:kCGBlendModeNormal alpha:1 - progress];
    [toImage drawInRect:bounds blendMode:kCGBlendModeNormal alpha:progress];
    
    UIImage *tintedImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return tintedImage;
}

@end
