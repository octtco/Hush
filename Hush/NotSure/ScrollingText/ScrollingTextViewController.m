//
//  ScrollingTextViewController.m
//  D7
//
//  Created by 蒙俊竹 on 2024/7/29.
//

#import "ScrollingTextViewController.h"
#import <QuartzCore/QuartzCore.h>

@interface ScrollingTextViewController () <UIScrollViewDelegate>

@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UITapGestureRecognizer *doubleTapGesture; //双击关闭

@end

@implementation ScrollingTextViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = self.backgroundColor; // 使用从 SettingsViewController 传递的颜色
    
    // 获取屏幕尺寸
    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    CGFloat screenHeight = [UIScreen mainScreen].bounds.size.height;
    //NSLog(@"Screen Width: %f, Screen Height: %f", screenWidth, screenHeight);
    
    // 创建一个 UIScrollView 用来容纳滚动的文字
    self.scrollView = [[UIScrollView alloc] initWithFrame:CGRectMake(0, 0, screenWidth, screenHeight)];
    self.scrollView.backgroundColor = [UIColor clearColor];
    self.scrollView.contentSize = CGSizeMake(screenWidth * 2, screenHeight); // 设置 contentSize 为屏幕宽度的两倍
    self.scrollView.showsHorizontalScrollIndicator = NO;
    self.scrollView.showsVerticalScrollIndicator = NO;
    self.scrollView.delegate = self;
    self.scrollView.minimumZoomScale = 1.0;
    self.scrollView.maximumZoomScale = 1.0;
    self.scrollView.scrollsToTop = NO;
    self.scrollView.bounces = NO;
    self.scrollView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:self.scrollView];
    
    // 打印 scrollView 的宽高
        //NSLog(@"ScrollView Initial Frame: %f x %f", self.scrollView.frame.size.width, self.scrollView.frame.size.height);
    
//    NSString *targetText = @"今天的天气可真好呀";
    // 创建一个 NSAttributedString 用于测量文本宽度
        NSAttributedString *attributedText = [[NSAttributedString alloc] initWithString:self.text attributes:@{ NSFontAttributeName : [UIFont systemFontOfSize:self.size]}];
        // 计算文本的实际宽度
        CGSize textSize = [attributedText boundingRectWithSize:CGSizeMake(1000000.0, self.size) options:NSStringDrawingUsesLineFragmentOrigin context:nil].size;

    
    // 创建一个 UILabel 用于显示文字
    self.label = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, textSize.width, self.scrollView.frame.size.height / 2)];
    self.label.text = self.text;
    self.label.textColor = self.textColor;
    self.label.textAlignment = NSTextAlignmentCenter;
    self.label.numberOfLines = 1; // 设置为单行显示
    self.label.lineBreakMode = NSLineBreakByClipping; // 直接剪切超出部分
    self.label.font = [UIFont systemFontOfSize:self.size];
    self.label.adjustsFontSizeToFitWidth = NO; // 不自动调整字体大小以适应宽度
    self.label.layer.shadowColor = [UIColor blackColor].CGColor;
    self.label.layer.shadowOffset = CGSizeMake(2, 2);
    self.label.layer.shadowOpacity = 0.5;
    self.label.layer.shadowRadius = 3;
    [self.scrollView addSubview:self.label];
    
    // 打印 label 的宽高
    //NSLog(@"Label Initial Frame: %f x %f", self.label.frame.size.width, self.label.frame.size.height);
    
    // 设置滚动速度
    self.scrollSpeed = self.scrollSpeed; // 使用从 SettingsViewController 传递的速度
    
    // 设置自动滚动
    if (self.isScrollingEnabled) {
        [NSTimer scheduledTimerWithTimeInterval:0.01 target:self selector:@selector(scrollText) userInfo:nil repeats:YES];
    }
    
    // 添加双击手势识别器
    self.doubleTapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDoubleTap:)];
    self.doubleTapGesture.numberOfTapsRequired = 2;
    [self.scrollView addGestureRecognizer:self.doubleTapGesture];
}

- (void)handleDoubleTap:(UITapGestureRecognizer *)gesture {
    if (gesture.state == UIGestureRecognizerStateEnded && gesture.numberOfTapsRequired == 2) {
        // 双击手势被触发
        [self dismissViewControllerAnimated:YES completion:nil];
    }
}

- (NSUInteger)supportedInterfaceOrientations {
    return self.isLandscapeEnabled ? UIInterfaceOrientationMaskLandscape : UIInterfaceOrientationMaskPortrait;
}

- (void)viewWillTransitionToSize:(CGSize)size withTransitionCoordinator:(id<UIViewControllerAnimatedTransitioning>)coordinator {
    [super viewWillTransitionToSize:size withTransitionCoordinator:coordinator];
    
    // 更新 scrollView 和 label 的尺寸
    CGFloat newScreenWidth = size.width;
    CGFloat newScreenHeight = size.height;
    
    self.scrollView.frame = CGRectMake(0, 0, newScreenWidth, newScreenHeight);
    self.scrollView.contentSize = CGSizeMake(newScreenWidth * 2, newScreenHeight); // 注意这里乘以2
    
    // 重新计算文本的实际宽度
    NSAttributedString *attributedText = [[NSAttributedString alloc] initWithString:self.label.text attributes:@{ NSFontAttributeName : self.label.font }];
    CGSize textSize = [attributedText boundingRectWithSize:CGSizeMake(1000000.0, self.label.frame.size.height) options:NSStringDrawingUsesLineFragmentOrigin context:nil].size;
    
    // 设置 label 的宽度为文本的实际宽度
    self.label.frame = CGRectMake(0, 0, textSize.width, self.scrollView.frame.size.height);
    
    // 更新 label 的位置，确保它始终位于 scrollView 的中心
    self.label.center = CGPointMake(newScreenWidth / 2, newScreenHeight / 2);
    
    // 打印 scrollView 和 label 的宽高
    //NSLog(@"ScrollView Frame After Transition: %f x %f", self.scrollView.frame.size.width, self.scrollView.frame.size.height);
    //NSLog(@"Label Frame After Transition: %f x %f", self.label.frame.size.width, self.label.frame.size.height);
}

- (void)scrollText {
    // 检查是否已经到达屏幕边缘
    if (self.label.center.x <= -self.view.frame.size.width / 2) {
        // 将标签移动到屏幕的右侧
        self.label.center = CGPointMake(self.view.frame.size.width + self.label.frame.size.width / 2, self.view.frame.size.height / 2);
    } else {
        // 移动标签以实现滚动效果
        self.label.center = CGPointMake(self.label.center.x - self.scrollSpeed, self.label.center.y);
    }
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    // 如果需要调整滚动行为，可以在这里做
}

@end
