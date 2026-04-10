//
//  Payment.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "Payment.h"
#import <StoreKit/StoreKit.h>
#import "PrefixHeader.h"

@interface Payment () <SKProductsRequestDelegate, SKPaymentTransactionObserver>
// 这个属性是用户正在购买的商品
@property(strong, nonatomic) SKProduct *product;

@property(assign, nonatomic, getter=isRecovered) BOOL recover;

@end

@implementation Payment

+ (Payment *)manager {
    static id manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[Payment alloc] init];
    });
    return manager;
}

- (void)purchaseProductWithIdentifier:(NSString *)productId {
    [UIView showHUDLoading];
    NSSet *productSet = [NSSet setWithObject:productId];
    SKProductsRequest *request = [[SKProductsRequest alloc] initWithProductIdentifiers:productSet];
    request.delegate = self;
    [request start];
}

- (void)purchaseRecover {
    [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
    [[SKPaymentQueue defaultQueue] restoreCompletedTransactions];
}

#pragma mark - SKProductsRequestDelegate

- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response {
    NSArray *products = response.products;
    if (products.count == 0) {
        [UIView showHUDWithStatus:@"Purchase failed" imageName:nil];
        NSLog(@"没有获得到对应的商品");
        return;
    }
    // 给属性赋值，方便购买成功后通过skproduct里的period属性得知用户购买的商品是那种vip时长的
    _product = products.firstObject;
    SKPayment *payment = [SKPayment paymentWithProduct:_product];
    [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
    [[SKPaymentQueue defaultQueue] addPayment:payment];
}

#pragma mark - SKPaymentTransactionObserver

- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions {
    // 获取商品的时长类型
    SKProductSubscriptionPeriod *period = _product.subscriptionPeriod;
    SKProductPeriodUnit unit = period.unit;
    NSDate *currentDate = [NSDate date];
    NSDate *expireDate = nil;
    
    SKPaymentTransaction *transaction = transactions.lastObject;
    switch (transaction.transactionState) {
        case SKPaymentTransactionStatePurchased:
            // 计算vip过期日期，保存入userdefault
            switch (unit) {
                case SKProductPeriodUnitDay:
                    expireDate = [currentDate dateByAddingDays:period.numberOfUnits];
                    break;
                case SKProductPeriodUnitWeek:
                    expireDate = [currentDate dateByAddingWeeks:period.numberOfUnits];
                    break;
                case SKProductPeriodUnitMonth:
                    expireDate = [currentDate dateByAddingMonths:period.numberOfUnits];
                    break;
                case SKProductPeriodUnitYear:
                    expireDate = [currentDate dateByAddingYears:period.numberOfUnits];
                    break;
                default:
                    break;
            }
            NSLog(@"%@", [transaction.transactionReceipt base64EncodedStringWithOptions:0]);

            if (_product != nil) {
                [[NSUserDefaults standardUserDefaults] setObject:expireDate forKey:@"vipExpire"];
                [UIView showHUDWithStatus:@"Purchase success" imageName:@"Success"];
                NSLog(@"交易完成");
            }
            break;
        case SKPaymentTransactionStateFailed:
            [UIView showHUDWithStatus:@"Purchase failed" imageName:nil];
            NSLog(@"交易失败，可能是网不好，%@", transaction.error);
            break;
        case SKPaymentTransactionStateRestored:
            self.recover = YES;
            NSLog(@"%@", [transaction.transactionReceipt base64EncodedStringWithOptions:0]);
            [UIView showHUDWithStatus:@"Purchase recovered" imageName:@"Success"];
            break;
        case SKPaymentTransactionStatePurchasing:
            NSLog(@"商品添加进列表");
            return;
        default:
            return;
    }
    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
}

- (void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue {
    if (!self.isRecovered) {
        [UIView showHUDWithStatus:@"Recover failed" imageName:nil];
    }
}


@end
