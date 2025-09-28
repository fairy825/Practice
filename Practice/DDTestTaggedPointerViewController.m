//
//  DDTestTaggedPointerViewController.m
//  Practice
//
//  Created by ByteDance on 2024/2/1.
//

#import "DDTestTaggedPointerViewController.h"

@interface DDTestTaggedPointerViewController ()

@end

@implementation DDTestTaggedPointerViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    NSArray<NSNumber *> *arr = @[@(0),@(1),@(2),@(3),@(4),@(5)];
    [arr enumerateObjectsUsingBlock:^(NSNumber * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (obj.integerValue == 1) {
            return;
        }
        NSLog(@"%d", obj.integerValue);
    }];
    // Do any additional setup after loading the view.
//    NSNumber *num1 = [NSNumber numberWithInt:1];
//    NSNumber *num2 = [NSNumber numberWithInt:2];
//    NSNumber *num3 = [NSNumber numberWithInt:3];
//    NSNumber *num4 = [NSNumber numberWithInt:0xFFFF];
//    NSNumber *num5 = [NSNumber numberWithInt:0xF000000000000F];
//    NSNumber *num6 = [NSNumber numberWithInt:0x100000000000000];
//    NSNumber *num7 = [NSNumber numberWithInt:3.1415927];
//
//    NSLog(@"num1(%@<%p>: %p): %@", [num1 class], &num1, num1, num1);
//    NSLog(@"num2(%@<%p>: %p): %@", [num2 class], &num2, num2, num2);
//    NSLog(@"num3(%@<%p>: %p): %@", [num3 class], &num3, num3, num3);
//    NSLog(@"num4(%@<%p>: %p): %@", [num4 class], &num4, num4, num4);
//    NSLog(@"num5(%@<%p>: %p): %@", [num5 class], &num5, num5, num5);
//    NSLog(@"num6(%@<%p>: %p): %@", [num6 class], &num6, num6, num6);
//    NSLog(@"num7(%@<%p>: %p): %@", [num7 class], &num7, num7, num7);
    
    /*NSString *str1 = @"abc";
    NSString *str2 = @"abc";
    NSString *str2_copy = [str2 copy];
    NSString *str2_mcopy = [str2 mutableCopy];
    NSString *str3 = [NSString stringWithFormat:@"abc"];
    NSString *str4 = [NSString stringWithFormat:@"%@", @"abc"];
    NSString *str4_copy = [str4 copy];
    NSString *str4_mcopy = [str4 mutableCopy];
    NSString *str5 = [NSString stringWithFormat:@"1234567890"];
    NSString *str6 = [NSString stringWithFormat:@"1234567890"];
    NSString *str6_copy = [str6 copy];
    NSString *str6_mcopy = [str6 mutableCopy];
    
    NSLog(@"str1(%@<%p>: %p): %@", [str1 class], &str1, str1, str1);
    NSLog(@"str2(%@<%p>: %p): %@", [str2 class], &str2, str2, str2);
    NSLog(@"str2_copy(%@<%p>: %p): %@", [str2_copy class], &str2_copy, str2_copy, str2_copy);
    NSLog(@"str2_mcopy(%@<%p>: %p): %@", [str2_mcopy class], &str2_mcopy, str2_mcopy, str2_mcopy);
    NSLog(@"===============");
    NSLog(@"str3(%@<%p>: %p): %@", [str3 class], &str3, str3, str3);
    NSLog(@"str4(%@<%p>: %p): %@", [str4 class], &str4, str4, str4);
    NSLog(@"str4_copy(%@<%p>: %p): %@", [str4_copy class], &str4_copy, str4_copy, str4_copy);
    NSLog(@"str4_mcopy(%@<%p>: %p): %@", [str4_mcopy class], &str4_mcopy, str4_mcopy, str4_mcopy);
    NSLog(@"===============");
    NSLog(@"str5(%@<%p>: %p): %@", [str5 class], &str5, str5, str5);
    NSLog(@"str6(%@<%p>: %p): %@", [str6 class], &str6, str6, str6);
    NSLog(@"str6_copy(%@<%p>: %p): %@", [str6_copy class], &str6_copy, str6_copy, str6_copy);
    NSLog(@"str6_mcopy(%@<%p>: %p): %@", [str6_mcopy class], &str6_mcopy, str6_mcopy, str6_mcopy);*/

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
