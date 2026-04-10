//
//  UITextField+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UITextField (Extension)

/// keepass默认的textField
+ (instancetype)textFieldWithText:(NSString * _Nullable)text;
/// keepass默认的textField
- (instancetype)initWithText:(NSString * _Nullable)text;

@end

NS_ASSUME_NONNULL_END
