//
//  UILabel+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UILabel+Extension.h"
#import "PrefixHeader.h"

@implementation UILabel (Extension)


+ (instancetype)labelWithText:(NSString * _Nullable)text fontSize:(NSUInteger)size bold:(BOOL)isBold textColor:(UIColor * _Nullable)textColor {
    return [[self alloc] initWithText:text fontSize:size bold:isBold textColor:textColor];
}

- (instancetype)initWithText:(NSString * _Nullable)text fontSize:(NSUInteger)size bold:(BOOL)isBold textColor:(UIColor * _Nullable)textColor {
    if (self = [super init]) {
        self.text = text;
        self.font = isBold ? [UIFont fontWithName:@"PingFangSC-Semibold" size: size] : [UIFont fontWithName:@"PingFang SC" size: size];
        self.textColor = textColor == nil ? RGBA(0, 0, 0, 1) : textColor;
        self.textAlignment = NSTextAlignmentCenter;
    }
    return self;
}



@end
