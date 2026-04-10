//
//  InterstitialAd.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_ADS

#import "PrefixHeader.h"
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface InterstitialAd : NSObject

+ (instancetype)sharedManager;
- (void)loadInterstitialAd;

@end

NS_ASSUME_NONNULL_END


#endif
