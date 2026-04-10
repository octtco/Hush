//
//  UIView+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIView (Extension)

@property (nonatomic, assign) CGFloat x;
@property (nonatomic, assign) CGFloat y;

- (void)showClickedAnimation;

- (void)showClickedAnimationWithLevel:(NSUInteger)level;

+ (void)showHUDLoading;
+ (void)showHUDWithStatus:(NSString *)status imageName:(NSString * _Nullable)imageName;

+ (UIView *)seperatorLineWithColor:(UIColor * _Nullable)color;

@end

NS_ASSUME_NONNULL_END
