//
//  UIColor+WFConvenience.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UIColor+WFConvenience.h"

@implementation UIColor (WFConvenience)

+ (UIColor *)wf_colorWithHex:(uint32_t)hex {
    uint8_t a = hex >> 24;
    uint8_t r = (hex & 0x00ff0000) >> 16;
    uint8_t g = (hex & 0x0000ff00) >> 8;
    uint8_t b = hex & 0x000000ff;
    return [UIColor colorWithRed:(r/255.0) green:(g/255.0) blue:(b/255.0) alpha:(a/255.0)];
}

@end
