//
//  ScrollCollectionCell.m
//  D7
//
//  Created by 蒙俊竹 on 2024/7/29.
//

#import "ScrollCollectionCell.h"
#import "PrefixHeader.h"

@interface ScrollCollectionCell ()
///mode名字
@property(strong, nonatomic) UILabel *nameLabel;

@end

@implementation ScrollCollectionCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setUpUI];
    }
    return self;
}

- (void)setMode:(NSString *)mode {
    _mode = mode;
    _nameLabel.text = mode;
}


#pragma mark - setUp

- (void)setUpUI {
    self.backgroundColor = KEEPASS_COLOR_BACKGROUND;
    CAGradientLayer *gl = [CAGradientLayer layer];
    gl.frame = CGRectMake(0,0,ZOOMW(166),ZOOM(54));
    gl.backgroundColor = [UIColor whiteColor].CGColor;
    gl.shadowColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:0.1500].CGColor;
    gl.shadowOffset = CGSizeMake(0,2);
    gl.shadowOpacity = 1;
    gl.cornerRadius = ZOOM(12);
    gl.shadowRadius = 4;
    [self.layer addSublayer:gl];
    
    // 添加子视图
    [self addSubview:self.nameLabel];
    [self addSubview:self.btn];

    // 添加约束
    [_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(ZOOM(16));
        make.left.equalTo(self).offset(ZOOM(12));
        make.width.mas_equalTo(ZOOMW(64));
        make.height.mas_equalTo(ZOOM(22));
    }];
    
    [_btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.nameLabel);
        make.right.equalTo(self.contentView).offset(ZOOM(-16));
    }];
    
    // 确保cell和Switch都是可交互的
    self.userInteractionEnabled = YES;
    self.btn.userInteractionEnabled = YES;
    
    // 确保btn在所有子视图中最前端
    [self bringSubviewToFront:_btn];
    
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
- (UILabel *)nameLabel {
    if (_nameLabel == nil) {
        UILabel *nameLabel = [UILabel labelWithText:nil fontSize:16 bold:NO textColor:RGBA(51, 51, 51, 1)];
        _nameLabel = nameLabel;
    }
    return _nameLabel;
}
@end

