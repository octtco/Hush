//
//  HomeCollectionViewCell.m
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/27.
//

#import "HomeCollectionViewCell.h"

@interface HomeCollectionViewCell ()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UIImageView *mainImageView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *descriptionLabel;
@property (nonatomic, strong) UIButton *actionButton;
@property (nonatomic, strong) UIImageView *lockImageView;
@property (nonatomic, assign) BOOL isUnlocked;

@end

@implementation HomeCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
        self.contentView.backgroundColor = [UIColor clearColor];
        self.backgroundColor = RGBA(235, 244, 252, 1);
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    [self setupUI];
}

#pragma mark - UI Setup

- (void)setupUI {
    // 注意：UICollectionViewCell 没有 selectionStyle，如需禁用高亮，可在 collectionView 设置
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.contentView addSubview:self.containerView];
    [self.containerView addSubview:self.mainImageView];
    [self.containerView addSubview:self.titleLabel];
    [self.containerView addSubview:self.descriptionLabel];
    [self.containerView addSubview:self.actionButton];
    [self.containerView addSubview:self.lockImageView];
}

- (void)addAllConstraints {
    [_containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(ZOOM(8), 0, ZOOM(8), 0));
    }];
    
    [_mainImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(ZOOM(16));
        make.left.equalTo(self.containerView).offset(ZOOM(16));
        make.right.equalTo(self.containerView).offset(ZOOM(-138));
        make.height.mas_equalTo(ZOOMW(120));
    }];
    
    [_titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(ZOOM(16));
        make.left.equalTo(self.mainImageView.mas_right).offset(ZOOM(10));
//        make.right.equalTo(self.containerView).offset(ZOOM(-10));
    }];
    
    [_descriptionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(ZOOM(4));
        make.left.equalTo(self.mainImageView.mas_right).offset(ZOOM(10));
        make.right.equalTo(self.containerView.mas_right).offset(ZOOM(-16));
    }];
    
    [_actionButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView).offset(ZOOM(16));
        make.right.equalTo(self.containerView).offset(ZOOM(-16));
        make.bottom.equalTo(self.containerView).offset(ZOOM(-16));
        make.height.mas_equalTo(ZOOM(40));
//        make.center.equalTo(self.mainImageView);
//        make.width.height.mas_equalTo(ZOOM(32));
    }];
    
    [_lockImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.mainImageView);
        make.width.height.mas_equalTo(ZOOM(32));
    }];
}


#pragma mark - Configuration

- (void)configureWithImage:(NSString *)image title:(NSString *)title description:(NSString *)description isUnlocked:(BOOL)isUnlocked {
    [self configureWithImage:image title:title description:description isUnlocked:isUnlocked unlockText:nil];
}

- (void)configureWithImage:(NSString *)image title:(NSString *)title description:(NSString *)description isUnlocked:(BOOL)isUnlocked unlockText:(nullable NSString *)unlockText {
    self.mainImageView.image = [UIImage imageNamed:image];
    self.titleLabel.text = title;
    self.descriptionLabel.text = description;
    self.lockImageView.hidden = isUnlocked;
    [self configureActionButtonForUnlockedState:isUnlocked unlockText:unlockText];
}

- (void)configureActionButtonForUnlockedState:(BOOL)isUnlocked unlockText:(NSString *)unlockText {
    if (isUnlocked) {
        _actionButton.backgroundColor = [UIColor whiteColor];
        [_actionButton setTitle:@"立即体验" forState:UIControlStateNormal];
        [_actionButton setTitleColor:RGB(51, 51, 51) forState:UIControlStateNormal];
        [_actionButton setImage:[UIImage imageNamed:@"A_experience"] forState:UIControlStateNormal];
        _actionButton.titleEdgeInsets = UIEdgeInsetsZero;
        _actionButton.imageEdgeInsets = UIEdgeInsetsZero;
    } else {
        _actionButton.backgroundColor = RGBA(32, 80, 129, 1);
        [_actionButton setTitle:unlockText ?: @"" forState:UIControlStateNormal];
        [_actionButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];

        UIImage *lockIcon = [UIImage imageNamed:@"A_lock"];
        [_actionButton setImage:lockIcon forState:UIControlStateNormal];

        _actionButton.titleEdgeInsets = UIEdgeInsetsMake(0, ZOOM(2), 0, 0);
        _actionButton.imageEdgeInsets = UIEdgeInsetsMake(0, 0, 0, ZOOM(2));
        _actionButton.contentHorizontalAlignment = UIControlContentHorizontalAlignmentCenter;
        _actionButton.titleLabel.font = [UIFont boldSystemFontOfSize:ZOOM(16)];
    }
    _actionButton.layer.cornerRadius = ZOOM(16);
    _isUnlocked = isUnlocked;
}


#pragma mark - Events

- (void)actionButtonTapped {
    if (self.actionButtonClickBlock) {
        NSInteger requiredCoins = 0;
        if (!_isUnlocked && self.actionButton.currentTitle) {
            NSError *error = nil;
            NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"(\\d+)" options:0 error:&error];
            NSTextCheckingResult *match = [regex firstMatchInString:self.actionButton.currentTitle
                                                              options:0
                                                                range:NSMakeRange(0, self.actionButton.currentTitle.length)];
            if (match) {
                requiredCoins = [[self.actionButton.currentTitle substringWithRange:[match range]] integerValue];
            }
        }
        self.actionButtonClickBlock(_isUnlocked, requiredCoins);
    }
}


#pragma mark - Lazy Loading

- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [[UIView alloc] init];
        _containerView.backgroundColor = RGB(243, 244, 246);
        _containerView.layer.cornerRadius = ZOOM(20);
        _containerView.layer.masksToBounds = YES;
    }
    return _containerView;
}

- (UIImageView *)mainImageView {
    if (!_mainImageView) {
        _mainImageView = [[UIImageView alloc] init];
        _mainImageView.contentMode = UIViewContentModeScaleAspectFill;
        _mainImageView.clipsToBounds = YES;
        _mainImageView.layer.cornerRadius = ZOOM(16);
    }
    return _mainImageView;
}

- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.textColor = RGB(51, 51, 51);
        _titleLabel.font = [UIFont systemFontOfSize:ZOOMW(16)];
        _titleLabel.numberOfLines = 0;
    }
    return _titleLabel;
}

- (UILabel *)descriptionLabel {
    if (!_descriptionLabel) {
        _descriptionLabel = [[UILabel alloc] init];
        _descriptionLabel.textColor = RGB(102, 102, 102);
        _descriptionLabel.font = [UIFont systemFontOfSize:ZOOM(16)];
        _descriptionLabel.numberOfLines = 0;
//        _descriptionLabel.hidden = YES;
    }
    return _descriptionLabel;
}

- (UIButton *)actionButton {
    if (!_actionButton) {
        _actionButton = [[UIButton alloc] init];
//        UIImage *image = [[UIImage imageNamed:@"A_Action"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
//        [_actionButton setBackgroundImage:image forState:UIControlStateNormal];
        _actionButton.backgroundColor = [UIColor whiteColor];
        _actionButton.layer.cornerRadius = ZOOM(16);
        [_actionButton setTitle:@"立即体验" forState:UIControlStateNormal];
        [_actionButton setImage:[UIImage imageNamed:@"A_experience"] forState:UIControlStateNormal];
        [_actionButton setTitleColor:RGB(51, 51, 51) forState:UIControlStateNormal];
        _actionButton.titleLabel.font = [UIFont boldSystemFontOfSize:ZOOM(16)];
        _actionButton.contentEdgeInsets = UIEdgeInsetsMake(0, ZOOM(16), 0, ZOOM(16));
        [_actionButton addTarget:self action:@selector(actionButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return _actionButton;
}

- (UIImageView *)lockImageView {
    if (!_lockImageView) {
        _lockImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"A_lock"]];
        _lockImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _lockImageView;
}

@end
