//
//  MemoListCell.m
//  DayTicker
//
//  Created by 刘一夫 on 2025/11/6.
//

#import "MemoCollectionCell.h"
#import "PrefixHeader.h"

@implementation MemoCollectionCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    // 卡片背景
    self.cardView = [[UIView alloc] init];
    self.cardView.backgroundColor = RGBA(235, 244, 252, 1);
    self.cardView.layer.cornerRadius = 12;
//    self.cardView.layer.shadowColor = [UIColor blackColor].CGColor;
//    self.cardView.layer.shadowOffset = CGSizeMake(0, 2);
//    self.cardView.layer.shadowRadius = 4;
//    self.cardView.layer.shadowOpacity = 0.1;
    [self.contentView addSubview:self.cardView];
    
    self.icon = [[UIImageView alloc] init];
    [self.icon setImage:[UIImage imageNamed:@"A_icon"]];
    self.icon.hidden = YES;
    [self.contentView addSubview:self.icon];
    
    // 标题标签
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.font = [UIFont systemFontOfSize:16];
    self.titleLabel.textColor = [UIColor blackColor];
    self.titleLabel.numberOfLines = 1;
    [self.cardView addSubview:self.titleLabel];
    
    // 时间标签
    self.timeLabel = [[UILabel alloc] init];
    self.timeLabel.font = [UIFont systemFontOfSize:12];
    self.timeLabel.textColor = [UIColor lightGrayColor];
    self.timeLabel.hidden = YES;
    [self.cardView addSubview:self.timeLabel];
    
    // 删除按钮
    self.editButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.editButton setImage:[UIImage imageNamed:@"A_edit_icon"] forState:UIControlStateNormal];
//    self.editButton.backgroundColor = [UIColor redColor];
//    self.editButton.layer.cornerRadius = 12;
    self.editButton.hidden = YES;
    [self.cardView addSubview:self.editButton];
    
    self.goImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"A_go"]];
    [self.cardView addSubview:self.goImageView];
    
    [self setupConstraints];
}

- (void)setupConstraints {
    [self.cardView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    [self.icon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.cardView).offset(ZOOM(12));
        make.left.equalTo(self.cardView).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(48));
        make.width.mas_equalTo(ZOOM(48));
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.cardView);
        make.left.equalTo(self).offset(ZOOM(16));
        make.right.equalTo(self.cardView).offset(-12);
    }];
    
    [self.contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(8);
        make.left.equalTo(self.titleLabel);
        make.right.equalTo(self.titleLabel);
    }];
    
    [self.timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.cardView).offset(-12);
        make.left.equalTo(self.titleLabel);
        make.right.equalTo(self.titleLabel);
    }];
    
    [self.editButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.cardView);
        make.right.equalTo(self.cardView).offset(ZOOM(-10));
        make.width.height.mas_equalTo(24);
    }];
    
    [self.goImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.cardView);
        make.right.equalTo(self.cardView).offset(ZOOM(-12));
        make.width.height.mas_equalTo(20);
    }];
}

- (void)setMemo:(MemoModel *)memo {
    _memo = memo;
    
    self.titleLabel.text = memo.title ?: @"No Title";
    self.contentLabel.text = memo.content ?: @"No Content";
    
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    if ([[NSCalendar currentCalendar] isDateInToday:memo.updateTime]) {
        formatter.dateFormat = @"'Today' HH:mm";
    } else {
        formatter.dateFormat = @"MM/dd HH:mm";
    }
    self.timeLabel.text = [formatter stringFromDate:memo.updateTime];
}

- (void)setIsEditing:(BOOL)isEditing {
    _isEditing = isEditing;
    self.editButton.hidden = !isEditing;
    self.goImageView.hidden = isEditing;

//    // 编辑模式下的动画效果
//    if (isEditing) {
//        [UIView animateWithDuration:0.3 animations:^{
//            self.cardView.transform = CGAffineTransformMakeScale(0.95, 0.95);
//        }];
//    } else {
//        [UIView animateWithDuration:0.3 animations:^{
//            self.cardView.transform = CGAffineTransformIdentity;
//        }];
//    }
}

@end
