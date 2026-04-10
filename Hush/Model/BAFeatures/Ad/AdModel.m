//
//  AdModel.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "AdModel.h"

@implementation AdModel

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{
        @"ADSAppId": @"adsAppId",
        @"splashSlotId": @"adsSplashSlotId",
        @"bannerSlotId": @"adsBannerSlotId",
        @"interstitialSlotId": @"adsInterstitialSlotId",
    };
}

@end
