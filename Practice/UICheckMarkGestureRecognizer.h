//
//  UICheckMarkGestureRecognizer.h
//  Practice
//
//  Created by ByteDance on 2024/8/2.
//

#import <UIKit/UIKit.h>
typedef NS_ENUM(NSInteger, CheckmarkPhases) {
    CheckmarkPhasesNotStarted = 0,
    CheckmarkPhasesInitialPoint = 1,
    CheckmarkPhasesDownStroke = 2,
    CheckmarkPhasesUpStroke = 2,
};

NS_ASSUME_NONNULL_BEGIN

@interface UICheckMarkGestureRecognizer : UIGestureRecognizer
@property (nonatomic , assign) CheckmarkPhases strokePhase;

@property (nonatomic, assign) CGPoint initialTouchPoint;

@property (nonatomic, strong) UITouch *trackedTouch;
@end

NS_ASSUME_NONNULL_END
