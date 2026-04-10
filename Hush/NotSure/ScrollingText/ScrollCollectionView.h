//
//  ScrollCollectionView.h
//  D7
//
//  Created by 蒙俊竹 on 2024/7/29.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol ScrollCollectionViewDelegate <NSObject>
- (void)buttonShouldUpdate:(UISwitch *)sender;
@end

@interface ScrollCollectionView : UICollectionView

@property (weak, nonatomic) id<ScrollCollectionViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
