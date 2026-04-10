#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

extern NSString * const FocusManagerDidUpdateCoinsNotification;

@interface FocusManager : NSObject

@property (nonatomic, assign) NSInteger focusCoins;

+ (instancetype)sharedManager;
- (BOOL)hasEnoughCoins:(NSInteger)requiredCoins;
- (void)deductCoins:(NSInteger)coins;
- (void)addCoins:(NSInteger)coins;
- (BOOL)isContentUnlocked:(NSString *)contentId;
- (void)unlockContent:(NSString *)contentId;

@end

NS_ASSUME_NONNULL_END
