//
//  UIButton+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIButton (Extension)

/// 设置这个属性可以扩大按钮的触摸范围
@property(nonatomic, assign) UIEdgeInsets hitTestEdgeInsets;

/// 创建圆角的button，textColor和backgroundcolor赋值nil默认keepass中按钮最常用的标题和背景颜色：（标题：KEEPASS_COLOR_WHITEMASK 背景色：KEEPASS_COLOR_HIGHTLIGHT）
+ (instancetype)buttonWithTitle:(NSString *)title fontSize:(NSUInteger)fontSize bold:(BOOL)isBold height:(CGFloat)height titleColor:(UIColor * _Nullable)titleColor backGroundColor:(UIColor * _Nullable)backgroundColor;

- (instancetype)initWithTitle:(NSString *)title fontSize:(NSUInteger)fontSize bold:(BOOL)isBold height:(CGFloat)height titleColor:(UIColor * _Nullable)titleColor backGroundColor:(UIColor * _Nullable)backgroundColor;

@end

NS_ASSUME_NONNULL_END
