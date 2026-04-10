//
//  UIView+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UIView+Extension.h"
#import "PrefixHeader.h"

@implementation UIView (Extension)

- (void)setX:(CGFloat)x
{
    CGRect frame = self.frame;
    frame.origin.x = x;
    self.frame = frame;
}

- (void)setY:(CGFloat)y
{
    CGRect frame = self.frame;
    frame.origin.y = y;
    self.frame = frame;
}

- (CGFloat)x
{
    return self.frame.origin.x;
}

- (CGFloat)y
{
    return self.frame.origin.y;
}


- (void)showClickedAnimation {
    [self showClickedAnimationWithLevel:5];
}

/// 能让视图显示类似被点击时的动画效果
/// @param level 缩放等级
- (void)showClickedAnimationWithLevel:(NSUInteger)level {
    CAKeyframeAnimation *anim = [[CAKeyframeAnimation alloc] init];
    anim.keyPath = @"transform";
    anim.duration = 0.2;
    anim.removedOnCompletion = YES;
    anim.fillMode = kCAFillModeForwards;
    
    CGFloat factor = 1.0 + level * 0.02;
    
    // 创建关键帧数组
    NSMutableArray *arrayKeyFrames = [NSMutableArray arrayWithCapacity:3];
    [arrayKeyFrames addObject:[NSValue valueWithCATransform3D:CATransform3DMakeScale(1.0, 1.0, 1.0)]];
    [arrayKeyFrames addObject:[NSValue valueWithCATransform3D:CATransform3DMakeScale(factor, factor, 1.0)]];
    [arrayKeyFrames addObject:[NSValue valueWithCATransform3D:CATransform3DMakeScale(1.0, 1.0, 1.0)]];
    anim.values = arrayKeyFrames;
    
    // 把动画加到图层
    [self.layer addAnimation:anim forKey:nil];
}

+ (void)showHUDLoading {
    [SVProgressHUD setBackgroundColor:KEEPASS_COLOR_BLACKMASK];
    [SVProgressHUD setFont:KEEPASS_FONT(14)];
    [SVProgressHUD setForegroundColor:[UIColor whiteColor]];
    [SVProgressHUD setCornerRadius:8];
    [SVProgressHUD setMinimumSize:CGSizeMake(200, 120)];
    [SVProgressHUD setDefaultMaskType:SVProgressHUDMaskTypeGradient];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        [SVProgressHUD showWithStatus:@"Loading"];
    });
}

+ (void)showHUDWithStatus:(NSString *)status imageName:(NSString * _Nullable)imageName {
    [SVProgressHUD setBackgroundColor:KEEPASS_COLOR_BLACKMASK];
    [SVProgressHUD setFont:KEEPASS_FONT(16)];
    [SVProgressHUD setForegroundColor:[UIColor whiteColor]];
    [SVProgressHUD setCornerRadius:12];
    [SVProgressHUD setMinimumSize:CGSizeMake(200, 120)];
    [SVProgressHUD setDefaultMaskType:SVProgressHUDMaskTypeClear];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        if (imageName == nil) {
            [SVProgressHUD showErrorWithStatus:status];
        } else {
            [SVProgressHUD showImage:[UIImage imageNamed:@"A_Success"] status:status];
        }
        
        // 两秒钟后销毁hud
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.6 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [SVProgressHUD dismiss];
        });
    });
}

+ (UIView *)seperatorLineWithColor:(UIColor * _Nullable)color {
    UIView *seperatorLine = [[UIView alloc] init];
    seperatorLine.backgroundColor = color == nil ? KEEPASS_GRAY_03 : color;
    [seperatorLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(1);
    }];
    return seperatorLine;
}

@end
