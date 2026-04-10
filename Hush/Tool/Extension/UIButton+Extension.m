//
//  UIButton+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UIButton+Extension.h"
#import <objc/runtime.h>
#import "PrefixHeader.h"

static const NSString *KEY_HIT_TEST_EDGE_INSETS =  @"HitTestEdgeInsets";

@implementation UIButton (Extension)

@dynamic hitTestEdgeInsets;

- (void)setHitTestEdgeInsets:(UIEdgeInsets)hitTestEdgeInsets {
    NSValue *value = [NSValue value:&hitTestEdgeInsets withObjCType:@encode(UIEdgeInsets)];
    objc_setAssociatedObject(self, &KEY_HIT_TEST_EDGE_INSETS, value, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (UIEdgeInsets)hitTestEdgeInsets {
    NSValue *value = objc_getAssociatedObject(self, &KEY_HIT_TEST_EDGE_INSETS);
    if(value) {
        UIEdgeInsets edgeInsets;
        [value getValue:&edgeInsets];
        return edgeInsets;
    }else {
       return UIEdgeInsetsZero;
    }
}

- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    if(UIEdgeInsetsEqualToEdgeInsets(self.hitTestEdgeInsets, UIEdgeInsetsZero) || !self.isEnabled || self.isHidden) {
        return [super pointInside:point withEvent:event];
    }
    CGRect relativeFrame = self.bounds;
    CGRect hitFrame = UIEdgeInsetsInsetRect(relativeFrame, self.hitTestEdgeInsets);
    return CGRectContainsPoint(hitFrame, point);
}

+ (instancetype)buttonWithTitle:(NSString *)title fontSize:(NSUInteger)fontSize bold:(BOOL)isBold height:(CGFloat)height titleColor:(UIColor * _Nullable)titleColor backGroundColor:(UIColor * _Nullable)backgroundColor {
    return [[self alloc] initWithTitle:title fontSize:fontSize bold:isBold height:(CGFloat)height titleColor:titleColor backGroundColor:backgroundColor];
}

- (instancetype)initWithTitle:(NSString *)title fontSize:(NSUInteger)fontSize bold:(BOOL)isBold height:(CGFloat)height titleColor:(UIColor * _Nullable)titleColor backGroundColor:(UIColor * _Nullable)backgroundColor {
    if (self = [self init]) {
        [self setTitle:title forState:UIControlStateNormal];
        self.titleLabel.font = isBold ? [UIFont fontWithName:@"PingFangSC-Semibold" size: fontSize] : [UIFont fontWithName:@"PingFang SC" size: fontSize];
        
        if (height != 0) {
            self.layer.cornerRadius = height * 0.5;
            self.layer.masksToBounds = YES;
            
            [self mas_makeConstraints:^(MASConstraintMaker *make) {
                make.height.mas_equalTo(height);
            }];
        }
        
        [self setTitleColor:titleColor == nil ? RGBA(255, 255, 255, 0.72) : titleColor forState:UIControlStateNormal];
        self.backgroundColor = backgroundColor == nil ? RGBA(91, 136, 204, 1) : backgroundColor;
        
    }
    return self;
}

@end
