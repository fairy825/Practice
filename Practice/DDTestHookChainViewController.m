//
//  DDTestHookChainViewController.m
//  Practice
//
//  Created by ByteDance on 12/16/25.
//

#import "DDTestHookChainViewController.h"
#import <objc/runtime.h>


@interface GrandParent : NSObject
- (void)foo;
@end

@implementation GrandParent

- (void)foo
{
    NSLog(@"%@ foo", NSStringFromClass(self.class));
}
@end


@interface Parent : GrandParent

@end

@implementation Parent


@end


@interface Child : Parent

@end

@implementation Child


@end



@implementation GrandParent(Hook)

+ (void)hookInstall
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSLog(@"GrandParent hook");
        Class class = [self class];

        SEL originalSelector = @selector(foo);
        SEL swizzledSelector = @selector(grandparent_foo);

        Method originalMethod = class_getInstanceMethod(class, originalSelector);
        Method swizzledMethod = class_getInstanceMethod(class, swizzledSelector);
        // 避免交换到父类的方法，先尝试添加被交换方法的新实现IMP
        BOOL didAddMethod = class_addMethod(class,
                                            originalSelector,
                                            method_getImplementation(swizzledMethod),
                                            method_getTypeEncoding(swizzledMethod));
        
        if (didAddMethod) { //添加成功：则表明没有实现IMP，将源SEL的IMP替换到交换SEL的IMP
            class_replaceMethod(class,
                                swizzledSelector,
                                method_getImplementation(originalMethod),
                                method_getTypeEncoding(originalMethod));
        } else { //添加失败：表明已实现，则可以直接交换实现IMP
            method_exchangeImplementations(originalMethod, swizzledMethod);
        }
    });
}

- (void)grandparent_foo
{
    NSLog(@"GrandParent grandparent_foo");
    [self grandparent_foo];
}

@end



@implementation Parent(Hook)

+ (void)hookInstall
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSLog(@"Parent hook");
        Class class = [self class];

        SEL originalSelector = @selector(foo);
        SEL swizzledSelector = @selector(parent_foo);

        Method originalMethod = class_getInstanceMethod(class, originalSelector);
        Method swizzledMethod = class_getInstanceMethod(class, swizzledSelector);
        // 避免交换到父类的方法，先尝试添加被交换方法的新实现IMP
        BOOL didAddMethod = class_addMethod(class,
                                            originalSelector,
                                            method_getImplementation(swizzledMethod),
                                            method_getTypeEncoding(swizzledMethod));
        
        if (didAddMethod) { //添加成功：则表明没有实现IMP，将源SEL的IMP替换到交换SEL的IMP
            class_replaceMethod(class,
                                swizzledSelector,
                                method_getImplementation(originalMethod),
                                method_getTypeEncoding(originalMethod));
        } else { //添加失败：表明已实现，则可以直接交换实现IMP
            method_exchangeImplementations(originalMethod, swizzledMethod);
        }
    });
}

- (void)parent_foo
{
    NSLog(@"Parent parent_foo");
    [self parent_foo];
}

@end


@interface DDTestHookChainViewController ()
@property(nonatomic, strong) Child *child;
@end

@implementation DDTestHookChainViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    /*
     先hook GrandParent再hook Parent
     [GrandParent hookInstall];
     [Parent hookInstall];
     日志如下：
     /// Parent parent_foo
     /// GrandParent grandparent_foo
     /// Child foo
     */
    
    /*
     先hook Parent再hook GrandParent
     [Parent hookInstall];
     [GrandParent hookInstall];
     
     日志如下：
     /// Parent parent_foo
     /// Child foo
     
     问题原因：方法链断裂
     Parent.foo -> parent_foo实现
     Parent.parent_foo -> GrandParent.foo的原始实现
     GrandParent.foo -> grandparent_foo实现
     GrandParent.grandparent_foo -> 原始的GrandParent.foo实现
     但是，Parent.parent_foo调用的是被GrandParent hook之前的原始实现，而不是被hook后的grandparent_foo。

     建议：总是先hook父类，再hook子类
     */
    [Parent hookInstall];
    [GrandParent hookInstall];
    
    self.child = [Child new];
    UIButton *button = [UIButton new];
    [button setTitle:@"tap" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor yellowColor];
    button.frame = CGRectMake(100, 400, 50, 50);
    [button addTarget:self action:@selector(onTap) forControlEvents:UIControlEventTouchDown];
    [self.view addSubview:button];
}

- (void)onTap
{
    [self.child foo];
}

@end
