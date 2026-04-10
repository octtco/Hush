//
//  TimeSetView.m
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/28.
//

#import "TimeSetView.h"

@interface TimeSetView ()

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *minusButton;
@property (nonatomic, strong) UIButton *plusButton;
@property (nonatomic, strong) UILabel *numberLabel;
@property (nonatomic, copy) NSString *title;

@end

@implementation TimeSetView

- (instancetype)initWithTitle:(NSString *)title number:(NSString *)number {
    self = [super init];
    if (self) {
        self.title = title;
        self.number = number;
        [self setupUI];
    }
    return self;
}


#pragma mark - UI Setup

- (void)setupUI {
    self.backgroundColor = [UIColor whiteColor];
    self.layer.cornerRadius = ZOOM(50);
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self addSubview:self.titleLabel];
    [self addSubview:self.minusButton];
    [self addSubview:self.plusButton];
    [self addSubview:self.numberLabel];
}

- (void)addAllConstraints {
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(ZOOM(12));
        make.centerX.equalTo(self);
    }];
    
    [_minusButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(ZOOM(46));
        make.bottom.equalTo(self).offset(ZOOM(-14));
        make.width.height.mas_equalTo(ZOOM(28));
    }];
    
    [_plusButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self).offset(ZOOM(-46));
        make.bottom.equalTo(self).offset(ZOOM(-14));
        make.width.height.mas_equalTo(ZOOM(28));
    }];
    
    [_numberLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.minusButton);
        make.centerX.equalTo(self);
    }];
}


#pragma mark - lazy load

- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.text = self.title;
        _titleLabel.textColor = RGB(86, 86, 86);
        _titleLabel.font = [UIFont systemFontOfSize:ZOOM(15) weight:UIFontWeightSemibold];
    }
    return _titleLabel;
}

- (UIButton *)minusButton {
    if (!_minusButton) {
        _minusButton = [[UIButton alloc] init];
        [_minusButton setBackgroundImage:[UIImage imageNamed:@"A_minus"] forState:UIControlStateNormal];
        [_minusButton addTarget:self action:@selector(minusTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return _minusButton;
}

- (UIButton *)plusButton {
    if (!_plusButton) {
        _plusButton = [[UIButton alloc] init];
        [_plusButton setBackgroundImage:[UIImage imageNamed:@"A_plus"] forState:UIControlStateNormal];
        [_plusButton addTarget:self action:@selector(plusTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return _plusButton;
}

- (UILabel *)numberLabel {
    if (!_numberLabel) {
        _numberLabel = [[UILabel alloc] init];
        _numberLabel.text = self.number;
        _numberLabel.textColor = RGBA(245, 151, 72, 1);
        UIFont *heavyFont = [UIFont fontWithName:@"AlibabaPuHuiTi-Heavy" size:ZOOM(34)];
        _numberLabel.font = heavyFont ?: [UIFont boldSystemFontOfSize:ZOOM(34)];
    }
    return _numberLabel;
}

- (NSInteger)currentValue {
    return [self.numberLabel.text integerValue];
}

- (void)setCurrentValue:(NSInteger)value {
    if (value < 1) value = 1;
    if (value > 120) value = 120;
    self.number = [NSString stringWithFormat:@"%ld", (long)value];
    self.numberLabel.text = self.number;
    if (self.onValueChanged) self.onValueChanged(value);
}

- (void)minusTapped {
    NSInteger v = [self.numberLabel.text integerValue];
    [self setCurrentValue:(v - 1)];
}

- (void)plusTapped {
    NSInteger v = [self.numberLabel.text integerValue];
    [self setCurrentValue:(v + 1)];
}

- (void)setControlsEnabled:(BOOL)enabled {
    self.minusButton.enabled = enabled;
    self.plusButton.enabled = enabled;
}


@end
