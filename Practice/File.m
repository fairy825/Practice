//
//  File.m
//  Practice
//
//  Created by ByteDance on 2025/1/23.
//


    UIButton *button1 = [[UIButton alloc] initWithFrame:CGRectMake(200, 600, 70, 30)];
    button1.backgroundColor = [UIColor whiteColor];
    [button1 setTitle:@"alphafill" forState:UIControlStateNormal];
    [button1 setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button1 addTarget:self action:@selector(alphafill)  forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:button1];