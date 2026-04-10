//
//  UICollectionView+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UICollectionView+Extension.h"

@implementation UICollectionView (Extension)

// 能播放cell被加载出来的动画
-(void)showAppearAnimation {
    self.alpha = 1.0;
    
    NSArray *cells = self.visibleCells;
    
    UICollectionViewFlowLayout *flowLayout = (UICollectionViewFlowLayout *)self.collectionViewLayout;
    CGFloat collectionLength;
    CGAffineTransform transform;
    if (flowLayout.scrollDirection == UICollectionViewScrollDirectionHorizontal) {
        collectionLength = self.bounds.size.width;
        transform = CGAffineTransformMakeTranslation(collectionLength, 0);
    } else {
        collectionLength = self.bounds.size.height;
        transform = CGAffineTransformMakeTranslation(0, collectionLength);
    }
    for (UICollectionViewCell *cell in cells.objectEnumerator) {
        cell.alpha = 1.0;
        cell.transform = transform;
        NSUInteger index = [cells indexOfObject:cell];
        [UIView animateWithDuration:0.7 delay:0.05 * index usingSpringWithDamping:0.8 initialSpringVelocity:0 options:0 animations:^{
            cell.transform = CGAffineTransformMakeTranslation(0, 0);
        } completion:nil];
    }
}

@end
