//
//  AdManager.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_ADS

#import "PrefixHeader.h"
#import <Foundation/Foundation.h>
#import "AdModel.h"

NS_ASSUME_NONNULL_BEGIN

typedef void (^AdCompletionBlock)(AdModel * _Nullable adModel, NSError * _Nullable error);

@interface AdManager : NSObject

@property(nonatomic, assign) BOOL isLaunching;
@property(nonatomic, strong) AdModel *adModel;

+ (instancetype)sharedManager;
- (void)handleAdsDataFeedback;
- (void)asyncInitializeIfPossibleAndNeeded;


@end

NS_ASSUME_NONNULL_END

#endif
