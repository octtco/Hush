//
//  MyCell.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "MyCell.h"

@interface MyCell ()

@property(strong, nonatomic) UIImageView *cardImageView;

@end

@implementation MyCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    self.contentView.backgroundColor = [UIColor clearColor];
    
    self.containerView = [[UIView alloc] init];
    self.containerView.backgroundColor = [UIColor clearColor];
    self.containerView.layer.cornerRadius = ZOOMW(12);
    self.containerView.layer.masksToBounds = YES;
    [self.contentView addSubview:self.containerView];
    
    self.cardImageView = [[UIImageView alloc] init];
    self.cardImageView.contentMode = UIViewContentModeScaleToFill;
    self.cardImageView.clipsToBounds = YES;
    [self.containerView addSubview:self.cardImageView];
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    [self.cardImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.containerView);
    }];
}

- (void)configureWithImageName:(NSString *)imageName {
    self.cardImageView.image = [UIImage imageNamed:imageName];
}

@end
