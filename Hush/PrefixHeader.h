//
//  PrefixHeader.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#ifndef PrefixHeader_h
#define PrefixHeader_h

// 屏幕缩放比例（相比于iphoneX)
#define ZOOMW(x) (x) * ZOOMFACTORW
#define ZOOM(x) (x) * ZOOMFACTOR

// 颜色风格
#define DEEP_COLOR RGBA(5, 183, 35, 1)
#define LIGHT_COLOR RGB(219, 236, 238)
#define DEEP_COLOR_1 RGBA(64, 216, 114, 1)
#define SHALLOW_COLOR RGBA(238, 255, 241, 1)
#define SHALLOW_GREY_COLOR RGBA(240, 240, 240, 1)

#define USER_BUBBLEVIEW RGBA(242, 148, 78, 1)
#define USER_TEXT RGBA(255, 255, 255, 1)
#define SERVICE_BUBBLEVIEW RGBA(255, 255, 255, 1)
#define SERVICE_TEXT RGBA(51, 51, 51, 1)

//计算器
#define FUN_COLOR RGBA(230, 231, 235, 1)
#define NUM_COLOR RGBA(255, 255, 255, 1)

// 常用颜色
#define BLACK_COLOR RGB(51, 51, 51)
#define WHITE_COLOR RGB(255, 255, 255)
#define GREY_COLOR RGB(102, 102, 102)
#define BACKGROUND_COLOR RGB(232, 232, 232)
#define SEPARATO_COLOR RGBA(51, 51, 51, 0.1)    // 分割线颜色
#define SHADOW_COLOR RGBA(51, 51, 51, 0.1)  // 阴影颜色
#define CLEAR_COLOR [UIColor clearColor]
#define BUBBLE_COLOR RGBA(40, 182, 87, 1)
#define TAB_COLOR RGBA(242, 148, 78, 1)

// 常用字体
#define FONT(NAME, SIZE) [UIFont fontWithName:NAME size:SIZE]
#define KEEPASS_FONT(SIZE) FONT(@"PingFang SC", SIZE)
#define KEEPASS_FONT_Regular(SIZE) FONT(@"PingFang SC-Regular", SIZE)
#define KEEPASS_FONT_Medium(SIZE) FONT(@"PingFangSC-Medium", SIZE)
#define KEEPASS_FONT_WBOLD(SIZE) [UIFont systemFontOfSize:SIZE weight:UIFontWeightBold]
#define KEEPASS_FONT_BOLD(SIZE) FONT(@"PingFangSC-Semibold", ZOOM(SIZE))

// 基础宏
#define RGBA(R, G, B, A) [UIColor colorWithRed:R / 255.0 green:G / 255.0 blue:B / 255.0 alpha:A]
#define RGB(R, G, B) RGBA(R, G, B, 1.0)
#define ZOOMFACTORW (kScreenWidth) * 1.0 / 375
#define ZOOMFACTOR (kScreenHeight) * 1.0 / 812

#import "Common.h"
#import "KeyGenerator.h"
#import "UIColor+WFConvenience.h"
#import "SAMKeychain.h"
#import "YYKit.h"
#import "SDWebImage.h"
#import "SVProgressHUD.h"
#import "AFNetworking.h"
#import "Masonry.h"
#import "UIButton+Extension.h"
#import "UIView+Extension.h"
#import "NSArray+Extension.h"
#import "UITextField+Extension.h"
#import "NSFileManager+Extension.h"
#import "UILabel+Extension.h"
#import "NSString+Extension.h"
#import "NSObject+Extension.h"
#import "UICollectionView+Extension.h"
#import "NSDictionary+Extension.h"


#define WFColorHex(var) [UIColor wf_colorWithHex:(var)]
#define WFPrimaryColor WFColorHex(0xFF07C362)
#define WFOrangeColor WFColorHex(0xFFFF984E)
#define WFCanvasColor WFColorHex(0xFFF0F0F0)
#define WFDisabledColor WFColorHex(0xFFEEEEEE)
#define WFTextColor1 WFColorHex(0xFF333333)
#define WFBackGroundColor WFColorHex(0xFFF0F0F0)
#define WFTextColor2 WFColorHex(0xAF666666)
#define WFTextColor3 WFColorHex(0xFF999999)

#define FONT_BOLD(SIZE) [UIFont systemFontOfSize:SIZE weight:UIFontWeightBold]
#define GRAY(level) [UIColor colorWithWhite:level / 255.0 alpha:1.0]
#define BUTTON_COLOR RGB(0, 185, 105)
#define TEXT_COLOR RGBA(255, 255, 255, 1)
#define KEEPASS_COLOR_button RGB(44, 125, 255)
#define KEEPASS_COLOR_BACKGROUND RGB(255, 255, 255)
#define KEEPASS_COLOR_HIGTLIGHT RGB(10, 132, 255)
#define KEEPASS_COLOR_WHITEMASK RGBA(255, 255, 255, 0.72)
#define KEEPASS_COLOR_BLACKMASK RGBA(0, 0, 0, 0.5)
#define KEEPASS_COLOR_GRAYMASK RGBA(238, 238, 238, 1)
#define KEEPASS_GRAY_01 GRAY(112)
#define KEEPASS_GRAY_02 GRAY(51)
#define KEEPASS_GRAY_03 GRAY(153)
#define KEEPASS_COLOR_TITLE GRAY(0)
#define KEEPASS_COLOR_BORD RGB(79, 136, 210)
#define KEEPASS_COLOR_PLACEHOLDER RGBA(153, 153, 153, 0.25)

#define WFPrimaryFont(var) [UIFont fontWithName:@"PingFang SC" size: (rpt(var))]
#define WFHeadLineFont(var) [UIFont fontWithName:@"PingFangSC-Semibold" size: (rpt(var))]

// A面开关宏
#define ENABLE_MAIN 0

#if ENABLE_MAIN

    #define ENABLE_ADS 1
    #define ENABLE_FEEDBACK 1
#import "NetworkManager.h"
#import <WeBox/WBABBridge.h>

#else

    #define ENABLE_ADS 0
    #define ENABLE_FEEDBACK 0

#endif


#endif /* PrefixHeader_h */
