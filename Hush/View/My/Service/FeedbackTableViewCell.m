//
//  FeedbackTableViewCell.m
//  Nook
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "FeedbackTableViewCell.h"

@interface FeedbackTableViewCell ()

@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) UIView *bubbleView;
@property (nonatomic, strong) UILabel *messageLabel;
@property (nonatomic, strong) UIImageView *messageImageView;
@property (nonatomic, strong) NSURLSessionDataTask *imageTask;
@property (nonatomic, copy) NSString *currentImageURL;
@property (nonatomic, assign) BOOL isSenderFlag;

@end

@implementation FeedbackTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)prepareForReuse {
    [super prepareForReuse];
    self.messageLabel.text = @"";
    self.bubbleView.layer.mask = nil;
    self.avatarImageView.image = nil;
    [self.imageTask cancel];
    self.imageTask = nil;
    self.currentImageURL = nil;
    self.messageImageView.image = nil;
    self.messageImageView.hidden = YES;
    self.messageLabel.hidden = NO;
}


#pragma mark - setupUI

- (void)setupUI {
    self.backgroundColor = CLEAR_COLOR;
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    self.separatorInset = UIEdgeInsetsMake(0, CGRectGetMaxX(self.contentView.frame) + 1000, 0, 0);
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.contentView addSubview:self.avatarImageView];
    [self.contentView addSubview:self.bubbleView];
    [self.bubbleView addSubview:self.messageLabel];
    [self.bubbleView addSubview:self.messageImageView];
}

- (void)addAllConstraints {
    [_bubbleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(8));
        make.left.equalTo(self.contentView).offset(ZOOM(16));
        make.right.lessThanOrEqualTo(self.contentView).offset(ZOOM(-16));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-8));
        make.width.lessThanOrEqualTo(self.contentView.mas_width).multipliedBy(0.72);
    }];
    
    [_messageLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.bubbleView).offset(ZOOM(10));
        make.left.equalTo(self.bubbleView).offset(ZOOM(12));
        make.right.equalTo(self.bubbleView).offset(ZOOM(-12));
        make.bottom.equalTo(self.bubbleView).offset(ZOOM(-10));
    }];
}


#pragma mark - events

- (void)handleLongPress:(UILongPressGestureRecognizer *)gestureRecognizer {
    if (gestureRecognizer.state == UIGestureRecognizerStateBegan) {
        [self setSelected:NO animated:NO];
        // 获取长按的位置
        CGPoint location = [gestureRecognizer locationInView:self.messageLabel];
        [self.messageLabel becomeFirstResponder];
        [self showMenuAtLocation:location];
    }
}

- (void)showMenuAtLocation:(CGPoint)location{
    UIMenuController *menuController = [UIMenuController sharedMenuController];
    UIMenuItem *copyItem = [[UIMenuItem alloc] initWithTitle:@"Copia" action:@selector(copyText:)];
    menuController.menuItems = @[copyItem];
    // 获取相对于 messageLabel 的目标矩形
    CGRect targetRect = CGRectMake(location.x, location.y, 1, 1);
    // 显示菜单
    [menuController showMenuFromView:self.messageLabel rect:targetRect];
}

- (void)copyText:(id)sender {
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    pasteboard.string = self.messageLabel.text;
    // 显示成功的弹窗
    [UIView showHUDWithStatus:@"Copiato" imageName:@"Success"];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    // 不调用父类方法，避免选中状态
}


#pragma mark - Configure Send and Receive Cell

#if ENABLE_FEEDBACK

- (void)updateAvatarAndBubbleConstraintsForSender:(BOOL)isSender {
    [self.avatarImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(8));
        make.width.height.mas_equalTo(ZOOM(42));
        if (isSender) {
            make.right.equalTo(self.contentView).offset(ZOOM(-16));
        } else {
            make.left.equalTo(self.contentView).offset(ZOOM(16));
        }
    }];

    [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(8));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-8));
        make.width.lessThanOrEqualTo(self.contentView.mas_width).multipliedBy(0.72);
        if (isSender) {
            make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOM(-10));
            make.left.greaterThanOrEqualTo(self.contentView).offset(ZOOM(16));
        } else {
            make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOM(10));
            make.right.lessThanOrEqualTo(self.contentView).offset(ZOOM(-16));
        }
    }];
}

- (void)configureWithText:(NSString *)text isSender:(BOOL)isSender {
    self.messageLabel.text = text ?: @"";
    self.isSenderFlag = isSender;
    self.messageLabel.hidden = NO;
    self.messageImageView.hidden = YES;

    // 设置头像
    if (isSender) {
        self.avatarImageView.image = [UIImage imageNamed:@"A_user"];
        self.bubbleView.backgroundColor = USER_BUBBLEVIEW;
        self.messageLabel.textColor = USER_TEXT;
    } else {
        self.avatarImageView.image = [UIImage imageNamed:@"A_service"];
        self.bubbleView.backgroundColor = SERVICE_BUBBLEVIEW;
        self.messageLabel.textColor = SERVICE_TEXT;
    }

    // 头像约束
    [self.avatarImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(10));
        make.width.height.mas_equalTo(ZOOM(44));
        if (isSender) {
            make.right.equalTo(self.contentView).offset(ZOOMW(-16));
        } else {
            make.left.equalTo(self.contentView).offset(ZOOMW(16));
        }
    }];

    // 气泡约束
    [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(10));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
        make.width.lessThanOrEqualTo(@(ZOOMW(260)));
        if (isSender) {
            make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOMW(-10));
        } else {
            make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOMW(10));
        }
    }];

    // 交由布局阶段统一刷新蒙版，避免 bounds 未更新导致的错误
    [self setNeedsLayout];

    [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeZero);
    }];
}

- (void)configureWithImageURL:(NSString *)imageURL isSender:(BOOL)isSender {
    [self configureWithImageURL:imageURL imageSize:CGSizeZero isSender:isSender];
}

- (void)configureWithImageURL:(NSString *)imageURL imageSize:(CGSize)imageSize isSender:(BOOL)isSender {
    self.isSenderFlag = isSender;
    self.messageLabel.hidden = YES;
    self.messageImageView.hidden = NO;
    self.avatarImageView.image = [UIImage imageNamed:(isSender ? @"A_user" : @"A_service")];

    [self updateAvatarAndBubbleConstraintsForSender:isSender];

    if (isSender) {
        self.bubbleView.backgroundColor = USER_BUBBLEVIEW;
    } else {
        self.bubbleView.backgroundColor = SERVICE_BUBBLEVIEW;
    }

    CGFloat presetRatio = (imageSize.height > 0.0f) ? (imageSize.width / imageSize.height) : 0.0f;
    CGFloat presetFixedW = (presetRatio > 1.0f) ? ZOOM(220) : ZOOM(160);
    CGFloat presetMaxW = [UIScreen mainScreen].bounds.size.width * 0.7f;
    CGFloat presetW = (presetRatio > 0.0f) ? MIN(presetFixedW, presetMaxW) : ZOOM(160);
    CGFloat presetH = (presetRatio > 0.0f) ? (presetW / presetRatio) : ZOOM(180);

    [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.bubbleView).offset(ZOOM(6));
        if (isSender) {
            make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
        } else {
            make.left.equalTo(self.bubbleView).offset(ZOOM(6));
        }
        make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
        make.width.mas_equalTo(presetW);
        make.height.mas_equalTo(presetH);
    }];

    [self.imageTask cancel];
    self.imageTask = nil;
    self.currentImageURL = imageURL;
    self.messageImageView.image = nil;

    if (![imageURL isKindOfClass:NSString.class] || imageURL.length == 0) {
        return;
    }
    if ([imageURL hasPrefix:@"data:image"]) {
        NSRange commaRange = [imageURL rangeOfString:@","];
        NSString *base64Part = (commaRange.location != NSNotFound && commaRange.location + 1 < imageURL.length) ? [imageURL substringFromIndex:commaRange.location + 1] : @"";
        NSData *rawData = [[NSData alloc] initWithBase64EncodedString:base64Part options:NSDataBase64DecodingIgnoreUnknownCharacters];
        UIImage *img = rawData ? [UIImage imageWithData:rawData] : nil;
        if (img) {
            self.messageImageView.image = img;
            CGFloat sw = [UIScreen mainScreen].bounds.size.width;
            CGFloat maxW = sw * 0.7f;
            CGFloat iw = img.size.width;
            CGFloat ih = img.size.height;
            CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
            BOOL isLandscape = ratio > 1.0f;
            CGFloat fixedW = isLandscape ? ZOOM(220) : ZOOM(160);
            CGFloat W = MIN(fixedW, maxW);
            CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);
            [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.bubbleView).offset(ZOOM(6));
                if (self.isSenderFlag) {
                    make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(self.bubbleView).offset(ZOOM(6));
                }
                make.width.mas_equalTo(W);
                make.height.mas_equalTo(H);
                make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
            }];
            if (self.onImageSizeUpdate &&
                (fabs(img.size.width - imageSize.width) > 0.5f || fabs(img.size.height - imageSize.height) > 0.5f)) {
                self.onImageSizeUpdate(img.size);
            }
            [self setNeedsLayout];
            return;
        }
    }
    NSURL *url = [NSURL URLWithString:imageURL];
    if (!url) {
        NSData *rawData = [[NSData alloc] initWithBase64EncodedString:imageURL options:NSDataBase64DecodingIgnoreUnknownCharacters];
        UIImage *img = rawData ? [UIImage imageWithData:rawData] : nil;
        if (!img) { return; }
        self.messageImageView.image = img;
        CGFloat sw = [UIScreen mainScreen].bounds.size.width;
        CGFloat maxW = sw * 0.7f;
        CGFloat iw = img.size.width;
        CGFloat ih = img.size.height;
        CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
        BOOL isLandscape = ratio > 1.0f;
        CGFloat fixedW = isLandscape ? ZOOM(220) : ZOOM(160);
        CGFloat W = MIN(fixedW, maxW);
        CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);
        [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.bubbleView).offset(ZOOM(6));
            if (self.isSenderFlag) {
                make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
            } else {
                make.left.equalTo(self.bubbleView).offset(ZOOM(6));
            }
            make.width.mas_equalTo(W);
            make.height.mas_equalTo(H);
            make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
        }];
        if (self.onImageSizeUpdate &&
            (fabs(img.size.width - imageSize.width) > 0.5f || fabs(img.size.height - imageSize.height) > 0.5f)) {
            self.onImageSizeUpdate(img.size);
        }
        [self setNeedsLayout];
        return;
    }
    __weak typeof(self) weakSelf = self;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithURL:url completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error || !data) {
            return;
        }
        UIImage *img = [UIImage imageWithData:data];
        if (!img) { return; }
        dispatch_async(dispatch_get_main_queue(), ^{
            if (![weakSelf.currentImageURL isEqualToString:imageURL]) { return; }
            weakSelf.messageImageView.image = img;
            CGFloat sw = [UIScreen mainScreen].bounds.size.width;
            CGFloat maxW = sw * 0.7f;
            CGFloat iw = img.size.width;
            CGFloat ih = img.size.height;
            CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
            BOOL isLandscape = ratio > 1.0f;
            CGFloat fixedW = isLandscape ? ZOOMW(220) : ZOOMW(160);
            CGFloat W = MIN(fixedW, maxW);
            CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);

            [weakSelf.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(weakSelf.bubbleView).offset(ZOOM(6));
                if (weakSelf.isSenderFlag) {
                    make.right.equalTo(weakSelf.bubbleView).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(weakSelf.bubbleView).offset(ZOOM(6));
                }
                make.width.mas_equalTo(W);
                make.height.mas_equalTo(H);
                make.bottom.equalTo(weakSelf.bubbleView).offset(ZOOM(-6));
            }];

            [weakSelf.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(weakSelf.contentView).offset(ZOOM(8));
                make.bottom.equalTo(weakSelf.contentView).offset(ZOOM(-8));
                make.width.lessThanOrEqualTo(weakSelf.contentView.mas_width).multipliedBy(0.72f);
                if (weakSelf.isSenderFlag) {
                    make.right.equalTo(weakSelf.avatarImageView.mas_left).offset(ZOOM(-10));
                    make.left.equalTo(weakSelf.messageImageView.mas_left).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(weakSelf.avatarImageView.mas_right).offset(ZOOM(10));
                    make.right.equalTo(weakSelf.messageImageView.mas_right).offset(ZOOM(6));
                }
            }];

            if (weakSelf.onImageSizeUpdate &&
                (fabs(img.size.width - imageSize.width) > 0.5f || fabs(img.size.height - imageSize.height) > 0.5f)) {
                weakSelf.onImageSizeUpdate(img.size);
            }
            [weakSelf setNeedsLayout];
        });
    }];
    self.imageTask = task;
    [task resume];
    [self setNeedsLayout];
}

#else

// 注意：由于出现单元格复用的情况，所以约束使用mas_remakeConstraints而非mas_makeConstraints和mas_updateConstraints
- (void)configureWithMessage:(FeedbackModel *)message iconSendImage:(UIImage*)sicon iconReceiveImage:(UIImage*)ricon{
    if (message.isSend) {
        self.isSenderFlag = YES;
        self.bubbleView.backgroundColor = USER_BUBBLEVIEW;
        self.messageLabel.textColor = USER_TEXT;
        self.avatarImageView.image = sicon;
        // 设置头像和气泡的约束
        [_avatarImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.width.height.mas_equalTo(ZOOM(44));
            make.right.equalTo(self.contentView).offset(ZOOMW(-16));
        }];
        [_bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
            make.width.lessThanOrEqualTo(@(ZOOMW(280)));
            make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOMW(-10));

        }];
    } else {
        self.isSenderFlag = NO;
        self.bubbleView.backgroundColor = SERVICE_BUBBLEVIEW;
        self.messageLabel.textColor = SERVICE_TEXT;
        self.avatarImageView.image = ricon;
        // 设置头像和气泡的约束
        [self.avatarImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.width.height.mas_equalTo(ZOOM(44));
            make.left.equalTo(self.contentView).offset(ZOOMW(16));
        }];
        [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
            make.width.lessThanOrEqualTo(@(ZOOMW(280)));
            make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOMW(10));

        }];
    }
    self.messageLabel.text = message.content;
}

- (void)configureWithImageURL:(NSString *)imageURL isSender:(BOOL)isSender {
    self.isSenderFlag = isSender;
    self.messageLabel.hidden = YES;
    self.messageImageView.hidden = NO;
    self.avatarImageView.image = [UIImage imageNamed:(isSender ? @"A_user" : @"A_service")];
    
    // 头像约束
    [self.avatarImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(10));
        make.width.height.mas_equalTo(ZOOM(44));
        if (isSender) {
            make.right.equalTo(self.contentView).offset(ZOOMW(-16));
        } else {
            make.left.equalTo(self.contentView).offset(ZOOMW(16));
        }
    }];
    
    // 气泡约束
    [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(ZOOM(10));
        make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
        make.width.lessThanOrEqualTo(@(ZOOMW(280)));
        if (isSender) {
            make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOMW(-10));
        } else {
            make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOMW(10));
        }
    }];
    
    // 气泡颜色
    if (isSender) {
        self.bubbleView.backgroundColor = USER_BUBBLEVIEW;
    } else {
        self.bubbleView.backgroundColor = SERVICE_BUBBLEVIEW;
    }
    
    // 预设尺寸（根据屏幕宽度限制）
    CGFloat sw = [UIScreen mainScreen].bounds.size.width;
    CGFloat maxW = sw * 0.7f;
    
    // 设置图片视图约束
    [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.bubbleView).offset(ZOOM(6));
        if (isSender) {
            make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
        } else {
            make.left.equalTo(self.bubbleView).offset(ZOOM(6));
        }
        make.width.mas_equalTo(ZOOMW(160));
        make.height.mas_equalTo(ZOOM(180));
        make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
    }];
    
    self.messageImageView.image = nil;
    if (![imageURL isKindOfClass:NSString.class] || imageURL.length == 0) {
        return;
    }
    
    // data:image 或 base64
    if ([imageURL hasPrefix:@"data:image"]) {
        NSRange commaRange = [imageURL rangeOfString:@","];
        NSString *base64Part = (commaRange.location != NSNotFound && commaRange.location + 1 < imageURL.length) ? [imageURL substringFromIndex:commaRange.location + 1] : @"";
        NSData *rawData = [[NSData alloc] initWithBase64EncodedString:base64Part options:NSDataBase64DecodingIgnoreUnknownCharacters];
        UIImage *img = rawData ? [UIImage imageWithData:rawData] : nil;
        if (img) {
            CGFloat iw = img.size.width;
            CGFloat ih = img.size.height;
            CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
            BOOL isLandscape = ratio > 1.0f;
            CGFloat fixedW = isLandscape ? ZOOMW(220) : ZOOMW(160);
            CGFloat W = MIN(fixedW, maxW);
            CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);
            self.messageImageView.image = img;
            [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.bubbleView).offset(ZOOM(6));
                if (isSender) {
                    make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(self.bubbleView).offset(ZOOM(6));
                }
                make.width.mas_equalTo(W);
                make.height.mas_equalTo(H);
                make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
            }];
            [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.contentView).offset(ZOOM(10));
                make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
                make.width.lessThanOrEqualTo(self.contentView.mas_width).multipliedBy(0.72f);
                if (isSender) {
                    make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOMW(-10));
                    make.left.equalTo(self.messageImageView.mas_left).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOMW(10));
                    make.right.equalTo(self.messageImageView.mas_right).offset(ZOOM(6));
                }
            }];
            [self setNeedsLayout];
            return;
        }
    }
    
    NSURL *url = [NSURL URLWithString:imageURL];
    if (!url) {
        // 尝试直接以 base64 解析
        NSData *rawData = [[NSData alloc] initWithBase64EncodedString:imageURL options:NSDataBase64DecodingIgnoreUnknownCharacters];
        UIImage *img = rawData ? [UIImage imageWithData:rawData] : nil;
        if (!img) { return; }
        CGFloat iw = img.size.width;
        CGFloat ih = img.size.height;
        CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
        BOOL isLandscape = ratio > 1.0f;
        CGFloat fixedW = isLandscape ? ZOOMW(220) : ZOOMW(160);
        CGFloat W = MIN(fixedW, maxW);
        CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);
        self.messageImageView.image = img;
        [self.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.bubbleView).offset(ZOOM(6));
            if (isSender) {
                make.right.equalTo(self.bubbleView).offset(ZOOM(-6));
            } else {
                make.left.equalTo(self.bubbleView).offset(ZOOM(6));
            }
            make.width.mas_equalTo(W);
            make.height.mas_equalTo(H);
            make.bottom.equalTo(self.bubbleView).offset(ZOOM(-6));
        }];
        [self.bubbleView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(ZOOM(10));
            make.bottom.equalTo(self.contentView).offset(ZOOM(-10));
            make.width.lessThanOrEqualTo(self.contentView.mas_width).multipliedBy(0.72f);
            if (isSender) {
                make.right.equalTo(self.avatarImageView.mas_left).offset(ZOOMW(-10));
                make.left.equalTo(self.messageImageView.mas_left).offset(ZOOM(-6));
            } else {
                make.left.equalTo(self.avatarImageView.mas_right).offset(ZOOMW(10));
                make.right.equalTo(self.messageImageView.mas_right).offset(ZOOM(6));
            }
        }];
        [self setNeedsLayout];
        return;
    }
    
    __weak typeof(self) weakSelf = self;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithURL:url completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error || !data) { return; }
        UIImage *img = [UIImage imageWithData:data];
        if (!img) { return; }
        dispatch_async(dispatch_get_main_queue(), ^{
            CGFloat iw = img.size.width;
            CGFloat ih = img.size.height;
            CGFloat ratio = (ih > 0.0f) ? (iw / ih) : 1.0f;
            BOOL isLandscape = ratio > 1.0f;
            CGFloat fixedW = isLandscape ? ZOOM(220) : ZOOM(160);
            CGFloat W = MIN(fixedW, maxW);
            CGFloat H = (ratio > 0.0f) ? (W / ratio) : ZOOM(180);
            weakSelf.messageImageView.image = img;
            [weakSelf.messageImageView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(weakSelf.bubbleView).offset(ZOOM(6));
                if (isSender) {
                    make.right.equalTo(weakSelf.bubbleView).offset(ZOOM(-6));
                } else {
                    make.left.equalTo(weakSelf.bubbleView).offset(ZOOM(6));
                }
                make.width.mas_equalTo(W);
                make.height.mas_equalTo(H);
                make.bottom.equalTo(weakSelf.bubbleView).offset(ZOOM(-6));
            }];
            [weakSelf setNeedsLayout];
        });
    }];
    [task resume];
}


#endif


#pragma mark - lazy load

- (UIImageView *)avatarImageView {
    if (!_avatarImageView) {
        _avatarImageView = [[UIImageView alloc] init];
        _avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        _avatarImageView.clipsToBounds = YES;
    }
    return _avatarImageView;
}

- (UIView *)bubbleView {
    if (!_bubbleView) {
        _bubbleView = [[UIView alloc] init];
        _bubbleView.layer.masksToBounds = YES;
        _bubbleView.layer.cornerRadius = ZOOM(12);
    }
    return _bubbleView;
}

- (UILabel *)messageLabel {
    if (!_messageLabel) {
        _messageLabel = [[UILabel alloc] init];
        _messageLabel.numberOfLines = 0;
        _messageLabel.font = [UIFont systemFontOfSize:ZOOM(16)];
        _messageLabel.lineBreakMode = NSLineBreakByWordWrapping;
        _messageLabel.userInteractionEnabled = YES;
        UILongPressGestureRecognizer *longPressGesture = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPress:)];
        [_messageLabel addGestureRecognizer:longPressGesture];
    }
    return _messageLabel;
}

- (UIImageView *)messageImageView {
    if (!_messageImageView) {
        _messageImageView = [[UIImageView alloc] init];
        _messageImageView.contentMode = UIViewContentModeScaleAspectFit;
        _messageImageView.clipsToBounds = YES;
        _messageImageView.hidden = YES;
        _messageImageView.backgroundColor = RGB(235, 235, 235);
        _messageImageView.backgroundColor = [UIColor clearColor];
        _messageImageView.layer.cornerRadius = ZOOM(10);
        _messageImageView.layer.masksToBounds = YES;
    }
    return _messageImageView;
}


@end
