//
//  UILabel+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UILabel (Extension)

/// textColor赋值nil默认keepass最常用的字体/标题颜色：KEEPASS_COLOR_TITLE
+ (instancetype)labelWithText:(NSString * _Nullable)text fontSize:(NSUInteger)size bold:(BOOL)isBold textColor:(UIColor * _Nullable)textColor;

- (instancetype)initWithText:(NSString * _Nullable)text fontSize:(NSUInteger)size bold:(BOOL)isBold textColor:(UIColor * _Nullable)textColor;


@end

NS_ASSUME_NONNULL_END
