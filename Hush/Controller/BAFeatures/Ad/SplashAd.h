//
//  SplashAd.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_ADS

#import "PrefixHeader.h"
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SplashAd : NSObject

+ (instancetype)sharedManager;
- (void)loadSplashAd;

@end

NS_ASSUME_NONNULL_END

#endif
