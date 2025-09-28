//
//  UICheckMarkGestureRecognizer.m
//  Practice
//
//  Created by ByteDance on 2024/8/2.
//

#import "UICheckMarkGestureRecognizer.h"

@implementation UICheckMarkGestureRecognizer
- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    NSLog(@"UICheckMarkGestureRecognizer touchesBegan view%@",NSStringFromClass(self.view.class));
    [super touchesBegan:touches withEvent:event];
    // 初始事件包含两次touch则直接失败
    if (touches.count != 1) {
        self.state = UIGestureRecognizerStateFailed;
    }
    if (self.trackedTouch == nil) {
        self.trackedTouch = [touches anyObject];
        self.strokePhase = CheckmarkPhasesInitialPoint;
        self.initialTouchPoint = [self.trackedTouch locationInView:self.view];
    } else {
        // 忽略掉除开始的touch以外的其他touches
        for (UITouch *touch in touches) {
            if (touch != self.trackedTouch) {
                [self ignoreTouch:touch forEvent:event];
            }
        }
    }
}
- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    NSLog(@"UICheckMarkGestureRecognizer touchesMoved view%@",NSStringFromClass(self.view.class));
    [super touchesMoved:touches withEvent:event];
    UITouch *newTouch = touches.anyObject;
    if (newTouch != self.trackedTouch) {
        self.state = UIGestureRecognizerStateFailed;
        return;
    }
    CGPoint newPoint = [newTouch locationInView:self.view];
    CGPoint previousPoint = [newTouch previousLocationInView:self.view];
    if (self.strokePhase == CheckmarkPhasesInitialPoint) {
        if (newPoint.x >= self.initialTouchPoint.x && newPoint.y >= self.initialTouchPoint.y) {
            self.strokePhase = CheckmarkPhasesDownStroke;
        } else {
            self.state = UIGestureRecognizerStateFailed;
        }
    } else if (self.strokePhase == CheckmarkPhasesDownStroke) {
        // Always keep moving left to right.
        if (newPoint.x >= previousPoint.x) {
            // If the y direction changes, the gesture is moving up again.
            // Otherwise, the down stroke continues.
            if (newPoint.y < previousPoint.y) {
                self.strokePhase = CheckmarkPhasesUpStroke;
            }
        } else {
            self.state = UIGestureRecognizerStateFailed;
        }
    } else if (self.strokePhase == CheckmarkPhasesUpStroke) {
        // If the new x value is to the left, or the new y value
        // changed directions again, the gesture fails.]
        if (newPoint.x < previousPoint.x || newPoint.y > previousPoint.y) {
            self.state = UIGestureRecognizerStateFailed;
        }
    }
}
- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    NSLog(@"UICheckMarkGestureRecognizer touchesEnded view%@",NSStringFromClass(self.view.class));
    [super touchesEnded:touches withEvent:event];
    UITouch *newTouch = touches.anyObject;
    CGPoint newPoint = [newTouch locationInView:self.view];
    if (newTouch != self.trackedTouch) {
        self.state = UIGestureRecognizerStateFailed;
        return;
    }
    if (self.state == UIGestureRecognizerStatePossible && self.strokePhase == CheckmarkPhasesUpStroke && newPoint.y < self.initialTouchPoint.y) {
        self.state = UIGestureRecognizerStateRecognized;
       } else {
           self.state = UIGestureRecognizerStateFailed;
       }
}
- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    NSLog(@"UICheckMarkGestureRecognizer touchesCancelled view%@",NSStringFromClass(self.view.class));
    [super touchesCancelled:touches withEvent:event];
    self.initialTouchPoint = CGPointZero;
    self.strokePhase = CheckmarkPhasesNotStarted;
    self.trackedTouch = nil;
    self.state = UIGestureRecognizerStateCancelled;
}

- (void)reset {
    NSLog(@"UICheckMarkGestureRecognizer reset view%@",NSStringFromClass(self.view.class));
    [super reset];
    self.initialTouchPoint = CGPointZero;
    self.strokePhase = CheckmarkPhasesNotStarted;
    self.trackedTouch = nil;
}
@end
