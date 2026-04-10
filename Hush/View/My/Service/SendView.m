//
//  SendView.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "SendView.h"

@implementation SendView

- (instancetype)init {
    self = [super init];
    if (self) {
        [self setUpUI];
    }
    return self;
}

- (void)setUpUI {
    self.backgroundColor = WHITE_COLOR;
    [self addAllSubviews];
    [self addAllConstraints];
}


#pragma mark - setup UI

- (void)setupUI {
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self addSubview:self.containerView];
    [self addSubview:self.sendBackView];
    [self addSubview:self.albumButton];
    [self addSubview:self.sendTextField];
    [self addSubview:self.sendButton];
}

- (void)addAllConstraints {
    [_containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [_sendBackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(ZOOMW(5));
        make.left.equalTo(self.albumButton.mas_right).offset(ZOOM(10));
        make.height.mas_equalTo(ZOOMW(54));
        make.right.equalTo(self.sendButton.mas_left).offset(ZOOM(-12));
    }];
    
    [_albumButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView).offset(ZOOM(16));
        make.centerY.equalTo(self.sendBackView);
        make.width.height.mas_equalTo(ZOOM(24));
    }];
    
    [_sendTextField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.sendBackView);
        make.left.equalTo(self.sendBackView).offset(ZOOMW(12));
        make.right.equalTo(self.sendBackView).offset(ZOOMW(-12));
    }];
    
    [_sendButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.sendBackView);
        make.right.equalTo(self.containerView).offset(ZOOM(-16));
        make.height.mas_equalTo(ZOOMW(24));
        make.width.mas_equalTo(ZOOMW(50));
    }];
}


#pragma mark - lazy load

- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [[UIView alloc] init];
        _containerView.backgroundColor = WHITE_COLOR;
    }
    return _containerView;
}

- (UIView *)sendBackView {
    if (!_sendBackView) {
        _sendBackView = [[UIView alloc] init];
        _sendBackView.backgroundColor = RGB(243, 243, 243);
        _sendBackView.layer.cornerRadius = ZOOMW(22);
    }
    return _sendBackView;
}

- (UIButton *)albumButton {
    if (!_albumButton) {
        self.albumButton = [[UIButton alloc] init];
        [self.albumButton setImage:[UIImage imageNamed:@"A_Photo"] forState:UIControlStateNormal];
    }
    return _albumButton;
}

- (UITextField *)sendTextField {
    if (!_sendTextField) {
        _sendTextField = [[UITextField alloc] init];
        _sendTextField.placeholder = @"Descrivi il tuo problema";
    }
    return _sendTextField;
}

- (UIButton *)sendButton {
    if (!_sendButton) {
        _sendButton = [[UIButton alloc] init];
//        [_sendButton setBackgroundImage:[UIImage imageNamed:@"A_send"] forState:UIControlStateNormal];
        [_sendButton setTitle:@"Inviare" forState:UIControlStateNormal];
        [_sendButton setTitleColor:RGBA(242, 148, 78, 1) forState:UIControlStateNormal];
    }
    return _sendButton;
}




@end
