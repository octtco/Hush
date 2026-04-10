//
//  InterstitialAd.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_ADS

#import "PrefixHeader.h"
#import "InterstitialAd.h"
#import <BUAdSDK/BUAdSDK.h>
#import "AdManager.h"

@interface InterstitialAd () <BUNativeExpressFullscreenVideoAdDelegate>

@property(nonatomic, strong) BUNativeExpressFullscreenVideoAd *fullscreenAd;

@end

@implementation InterstitialAd

+ (instancetype)sharedManager {
    static id instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[InterstitialAd alloc] init];
    });
    return instance;
}

/******** 插全屏广告配置 *********/
- (void)loadInterstitialAd {
    BUAdSlot *slot = [[BUAdSlot alloc] init];
    slot.ID = [AdManager sharedManager].adModel.interstitialSlotId;
    slot.mediation.mutedIfCan = NO;
    BUNativeExpressFullscreenVideoAd *fullscreenAd = [[BUNativeExpressFullscreenVideoAd alloc] initWithSlot:slot];
    [fullscreenAd.mediation addParam:@(0) withKey:@"show_direction"];
    fullscreenAd.delegate = self;
    self.fullscreenAd = fullscreenAd;
    [self.fullscreenAd loadAdData];
}


#pragma mark - BUMNativeExpressFullscreenVideoAdDelegate

/******** 插全屏广告回调处理 *********/

// 广告加载成功
- (void)nativeExpressFullscreenVideoAdDidLoad:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {
    NSLog(@"插屏广告加载成功");
    // 广告加载成功之后，调用展示
    UIViewController * rootVC = UIApplication.sharedApplication.keyWindow.rootViewController;
    [fullscreenVideoAd showAdFromRootViewController:rootVC];
}

// 广告加载失败
- (void)nativeExpressFullscreenVideoAd:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd didFailWithError:(NSError *_Nullable)error {
    NSLog(@"插屏广告加载失败：%@", error.localizedDescription);
}

// 广告素材加载完成
- (void)nativeExpressFullscreenVideoAdDidDownLoadVideo:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {

}

// 广告即将展示
- (void)nativeExpressFullscreenVideoAdWillVisible:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {

}

// 广告已经展示
- (void)nativeExpressFullscreenVideoAdDidVisible:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {
    NSLog(@"插屏广告展示成功");
}

// 广告被点击
- (void)nativeExpressFullscreenVideoAdDidClick:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {
    NSLog(@"插屏广告被点击");
}

// 广告被点击跳过
- (void)nativeExpressFullscreenVideoAdDidClickSkip:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {
    NSLog(@"插屏广告被点击跳过");
}

// 广告即将关闭
- (void)nativeExpressFullscreenVideoAdWillClose:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {

}

// 广告已经关闭
- (void)nativeExpressFullscreenVideoAdDidClose:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd {
    NSLog(@"插屏广告已经关闭");
}

// 广告视频播放完成
- (void)nativeExpressFullscreenVideoAdDidPlayFinish:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd didFailWithError:(NSError *_Nullable)error {
    NSLog(@"插屏广告视频播放完成");
}

// 广告展示失败
- (void)nativeExpressFullscreenVideoAdDidShowFailed:(BUNativeExpressFullscreenVideoAd *_Nonnull)fullscreenVideoAd error:(NSError *_Nonnull)error {
    NSLog(@"插屏广告展示失败：%@", error.localizedDescription);
}

// 即将弹出广告详情页回调
- (void)nativeExpressFullscreenVideoAdWillPresentFullScreenModal:(BUNativeExpressFullscreenVideoAd *_Nonnull)fullscreenVideoAd {

}

// 奖励验证回调成功
- (void)nativeExpressFullscreenVideoAdServerRewardDidSucceed:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd verify:(BOOL)verify {

}

// 奖励验证回调失败
- (void)nativeExpressFullscreenVideoAdServerRewardDidFail:(BUNativeExpressFullscreenVideoAd *)fullscreenVideoAd error:(NSError *)error {

}


@end


#endif
