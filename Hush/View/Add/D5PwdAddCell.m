//
//  D5PwdAddCell.m
//  white_weboxaa
//
//  Created by xzkj on 2024/2/22.
//

#import "D5PwdAddCell.h"
#import "D5PwdPrefixHeader.h"

@interface D5PwdAddCell ()

@end

@implementation D5PwdAddCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setUpUI];
    }
    return self;
}

#pragma mark - 设置间隔
- (void)setFrame:(CGRect)frame
{
     frame.origin.y += ZOOM(10);
     frame.size.height -= ZOOM(10);
     [super setFrame:frame];
}
 
#pragma mark - setUp

- (void)setUpUI {
    self.backgroundColor = KEEPASS_COLOR_BACKGROUND;
    self.layer.borderWidth = ZOOM(1);
    self.layer.borderColor = RGBA(51, 51, 51, 0.2).CGColor;
    self.layer.cornerRadius = ZOOM(12);
    //横线上的文本框中的字的颜色
    self.textField.font = [UIFont fontWithName:@"PingFang SC" size: ZOOM(14)];
    self.textField.textColor = RGBA(51, 51, 51, 1);
    
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.contentView addSubview:self.textField];
    [self.contentView addSubview:self.accessoryButton];
    [self.contentView addSubview:self.nameLabel];
}

- (void)addAllConstraints {
    
    [_textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(ZOOM(16));
        make.right.equalTo(self.accessoryButton.mas_left);
        make.top.equalTo(self.nameLabel.mas_bottom).offset(ZOOM(10));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
    }];
    
    
    [_accessoryButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.contentView).offset(ZOOM(-16));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
        make.height.mas_equalTo(ZOOM(36));
        make.width.mas_equalTo(ZOOM(36));
    }];
    
    [_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.left.equalTo(self.contentView).offset(ZOOM(25));
            make.width.mas_lessThanOrEqualTo(ZOOM(200));
            make.bottom.equalTo(self.contentView).offset(ZOOM(-45));
    }];
}

#pragma mark - 懒加载

- (UITextField *)textField {
    if (_textField == nil) {
        _textField = [UITextField textFieldWithText:nil];
        _textField.contentVerticalAlignment = UIControlContentVerticalAlignmentCenter;
    }
    return _textField;
}

- (UIButton *)accessoryButton {
    if (_accessoryButton == nil) {
        
        _accessoryButton = [UIButton buttonWithType:UIButtonTypeCustom];
        _accessoryButton.hitTestEdgeInsets = UIEdgeInsetsMake(-10, -10, -10, -10);
        _accessoryButton.layer.cornerRadius = ZOOM(8);
        _accessoryButton.layer.masksToBounds = YES;
    }
    return _accessoryButton;
}

- (UILabel *)nameLabel {
    if (_nameLabel == nil) {
        UILabel *nameLabel = [UILabel labelWithText:nil fontSize:ZOOM(16) bold:YES textColor:RGB(0, 0, 0)];
        _nameLabel = nameLabel;
    }
    return _nameLabel;
}
@end

