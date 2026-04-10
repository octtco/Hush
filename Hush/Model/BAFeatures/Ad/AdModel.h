//
//  AdModel.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AdModel : NSObject

@property (copy, nonatomic) NSString *ADSAppId; // 广告应用ID
@property (copy, nonatomic) NSString *splashSlotId;  // 开屏广告位
@property (copy, nonatomic) NSString *bannerSlotId;  // Banner广告位
@property (copy, nonatomic) NSString *interstitialSlotId; // 插屏广告位

@end

NS_ASSUME_NONNULL_END
