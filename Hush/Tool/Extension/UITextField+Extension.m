//
//  UITextField+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UITextField+Extension.h"
#import "PrefixHeader.h"

@implementation UITextField (Extension)

/// keepass默认的textField
+ (instancetype)textFieldWithText:(NSString * _Nullable)text {
    return [[self alloc] initWithText:text];
}

/// keepass默认的textField
- (instancetype)initWithText:(NSString * _Nullable)text {
    if (self = [super init]) {
        
        self.textColor = KEEPASS_COLOR_WHITEMASK;
        self.tintColor = KEEPASS_COLOR_WHITEMASK;
        self.font = KEEPASS_FONT(15);
        self.text = text;
        self.clearButtonMode =UITextFieldViewModeWhileEditing;
        self.leftViewMode = UITextFieldViewModeAlways;
        self.leftView = [[UIView alloc] init];
        
        [self.leftView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(10);
        }];
        
        [self mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(20);
        }];
    }
    
    return self;
}

@end
