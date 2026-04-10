//
//  MemoListCell.h
//  DayTicker
//
//  Created by 刘一夫 on 2025/11/6.
//

#import <UIKit/UIKit.h>
#import "MemoModel.h"

@interface MemoCollectionCell : UICollectionViewCell

@property (nonatomic, strong) MemoModel *memo;
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIImageView *icon;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *contentLabel;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) UIButton *editButton;
@property (nonatomic, strong) UIImageView *goImageView;
@property (nonatomic, assign) BOOL isEditing;

@end
