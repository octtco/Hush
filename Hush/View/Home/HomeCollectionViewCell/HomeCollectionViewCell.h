//
//  HomeTableViewCell.h
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^ActionButtonClickBlock)(BOOL isUnlocked, NSInteger requiredCoins);

@interface HomeCollectionViewCell : UICollectionViewCell

@property (nonatomic, copy) ActionButtonClickBlock actionButtonClickBlock;

- (void)configureWithImage:(NSString *)image title:(NSString *)title description:(NSString *)description isUnlocked:(BOOL)isUnlocked;
- (void)configureWithImage:(NSString *)image title:(NSString *)title description:(NSString *)description isUnlocked:(BOOL)isUnlocked unlockText:(nullable NSString *)unlockText;

@end

NS_ASSUME_NONNULL_END
