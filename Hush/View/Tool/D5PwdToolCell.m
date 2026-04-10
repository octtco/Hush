//
//  ToolCell.m
//  D2PwdBook
//
//  Created by xzkj on 2024/3/11.
//

#import "D5PwdToolCell.h"
#import "D5PwdPrefixHeader.h"

@implementation D5PwdToolCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setUpUI];
    }
    return self;
}

#pragma mark - setUp

- (void)setUpUI {
    self.backgroundColor = KEEPASS_COLOR_BACKGROUND;
    //self.backgroundColor = [UIColor blueColor];
    self.textLabel.textColor = RGBA(51, 51, 51, 1);
    self.textLabel.font = KEEPASS_FONT(16);
    self.layer.borderWidth = ZOOM(1);
    self.layer.borderColor = RGBA(51, 51, 51, 0.2).CGColor;
    self.layer.cornerRadius = 12;
    
    // 添加子视图
    //[self addSubview:self.seperator];
    [self addSubview:self.btn];

    // 添加约束
    /*
    [_seperator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.right.equalTo(self);
    }];
    */
    [_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.textLabel);
        make.right.equalTo(self.contentView).offset(ZOOM(-16));
    }];
     
}

- (void)setFrame:(CGRect)frame
{
    frame.origin.y += ZOOM(20);
    frame.size.height -= ZOOM(12);
    [super setFrame:frame];
}

#pragma mark - 懒加载
- (UISwitch *)btn {
    if (_btn == nil) {
        _btn = [[UISwitch alloc] init];
        _btn.onTintColor = RGB(6, 118, 249);
        _btn.tintColor = RGB(197, 197, 197);
    }
    return _btn;
}
@end
