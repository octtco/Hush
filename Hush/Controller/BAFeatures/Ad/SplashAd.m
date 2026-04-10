//
//  SplashAd.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_ADS

#import "PrefixHeader.h"
#import "SplashAd.h"
#import <BUAdSDK/BUAdSDK.h>
#import "AdManager.h"

@interface SplashAd () <BUSplashAdDelegate>

@property (nonatomic, strong) BUSplashAd *splashAd;

@end

@implementation SplashAd

+ (instancetype)sharedManager {
    static id instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[SplashAd alloc] init];
    });
    return instance;
}

/******** 开屏广告配置 *********/
- (void)loadSplashAd {
    BUAdSlot *slot = [[BUAdSlot alloc] init];
    slot.ID = [AdManager sharedManager].adModel.splashSlotId;
    // 兜底广告配置
    slot.mediation.splashUserData = ({
        BUMSplashUserData *splashUserData = [[BUMSplashUserData alloc] init];
        splashUserData.adnName = @"pangle";    // 广告商名称（兜底：穿山甲）
        splashUserData.rit = @"890275690";  // 代码位ID
        // 设置兜底代码位时，当'adnName = xxx'时'appID'需与初始化时应用ID保持一致
        splashUserData.appID = @"5627896";
        splashUserData;
    });
    BUSplashAd *splashAd = [[BUSplashAd alloc] initWithSlot:slot adSize:[UIScreen mainScreen].bounds.size];
    splashAd.delegate = self;   // 广告代理
    self.splashAd = splashAd;

    [self.splashAd loadAdData]; // 加载成功后会回调 splashAdLoadSuccess方法
}


#pragma mark - BUMSplashAdDelegate

/******** 开屏广告回调处理 *********/

// 加载成功
- (void)splashAdLoadSuccess:(nonnull BUSplashAd *)splashAd {
    NSLog(@"开屏广告加载成功");
    UIViewController * rootVC = UIApplication.sharedApplication.keyWindow.rootViewController;
    [splashAd showSplashViewInRootViewController:rootVC]; // 将广告内容展示在rootViewController上
}

// 加载失败
- (void)splashAdLoadFail:(nonnull BUSplashAd *)splashAd error:(BUAdError * _Nullable)error {
    NSLog(@"开屏广告加载失败:%@", error.localizedDescription);

    // 发送广告加载失败的通知
    [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
}

// 广告即将展示
- (void)splashAdWillShow:(nonnull BUSplashAd *)splashAd {
    NSLog(@"开屏广告即将展示");
}

// 广告已经展示
- (void)splashAdDidShow:(BUSplashAd *)splashAd {
    NSLog(@"开屏广告已经展示");
}

// 广告被点击
- (void)splashAdDidClick:(nonnull BUSplashAd *)splashAd {
    NSLog(@"开屏广告被点击");
}

// 广告视图被关闭
- (void)splashAdDidClose:(BUSplashAd *)splashAd closeType:(BUSplashAdCloseType)closeType {
    if (closeType == BUSplashAdCloseType_ClickAd) {
        return; // 如果点击了广告，那么关闭广告的职责交给splashDidCloseOtherController
    } else {
        NSLog(@"开屏广告视图被关闭");
        [splashAd.mediation destoryAd]; //销毁广告对象

        // 发送广告关闭的通知
        [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
    }
}

// 广告展示失败
- (void)splashAdDidShowFailed:(BUSplashAd *_Nonnull)splashAd error:(NSError *)error {
    NSLog(@"开屏广告展示失败");

    // 发送广告展示失败的通知
    [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
}

// 用户与广告进行交互并导致其他控制器关闭时
- (void)splashDidCloseOtherController:(BUSplashAd *)splashAd interactionType:(BUInteractionType)interactionType {
    NSLog(@"用户与广告进行交互结束");
    [splashAd.mediation destoryAd]; //销毁广告对象

    // 发送用户与广告进行交互结束的通知
    [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
}

// 开屏广告视图控制器关闭时
- (void)splashAdViewControllerDidClose:(BUSplashAd *)splashAd {
    [splashAd.mediation destoryAd]; //销毁广告对象
}

@end


#endif
