//
//  Payment.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Payment : NSObject

@property(class, nonatomic, readonly) Payment *manager;

- (void)purchaseProductWithIdentifier:(NSString *)productId;
/// 恢复购买
- (void)purchaseRecover;

@end

NS_ASSUME_NONNULL_END
