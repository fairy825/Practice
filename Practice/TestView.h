//
//  TestView.h
//  Practice
//
//  Created by ByteDance on 2022/9/18.
//

#import <UIKit/UIKit.h>
#import "IntrinsicView.h"
NS_ASSUME_NONNULL_BEGIN

@interface TestView : UIView
@property (nonatomic) CGSize extendSize;
@property (nonatomic,weak) IntrinsicView *parent;
@end

NS_ASSUME_NONNULL_END
