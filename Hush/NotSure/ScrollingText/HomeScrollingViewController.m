//
//  HomeScrollingViewController.m
//  AccBoxB
//
//  Created by 蒙俊竹 on 2024/7/30.
//

#import "HomeScrollingViewController.h"
#import "PrefixHeader.h"
#import "SettingsViewController.h"

@interface HomeScrollingViewController ()

/** 悬浮按钮 */
@property(strong, nonatomic) UIButton *SettingPagebutton;
@property (nonatomic, strong) UITextField *tipText;

@end

@implementation HomeScrollingViewController

- (void)loadView {
    [super loadView];
    [self setUpUI];
}

- (void)viewDidLoad {
    [super viewDidLoad];
}


#pragma mark - setup

- (void)setUpUI {
    [self addAllSubviews];
    [self addAllConstraints];

}

- (void)addAllSubviews {
    [self.view addSubview:self.SettingPagebutton];
    [self.view addSubview:self.tipText];
}

- (void)addAllConstraints {
    
    [_SettingPagebutton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.centerY.equalTo(self.view);
        make.height.width.mas_equalTo(ZOOM(48));
    }];
    
    [_tipText mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.SettingPagebutton.mas_bottom).offset(ZOOM(10));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(105));
        make.centerX.equalTo(self.view);
    }];
}


- (void)gotoSettingPage:(UIButton *)sender {
    // copyButton显示点击效果
    [sender showClickedAnimationWithLevel:2];
    [self.view endEditing:YES];
    
    // 实例化配置视图控制器
    SettingsViewController *settingVC = [[SettingsViewController alloc] init];
    settingVC.modalPresentationStyle = UIModalPresentationOverFullScreen;
    // 将滚动字幕视图控制器显示出来
    [self presentViewController:settingVC animated:YES completion:^{
        [SVProgressHUD dismiss];
    }];
}

#pragma mark - 懒加载

- (UIButton *)SettingPagebutton {
    if(!_SettingPagebutton) {
        _SettingPagebutton = [UIButton buttonWithType:UIButtonTypeCustom];
        _SettingPagebutton.backgroundColor = [UIColor clearColor];
        _SettingPagebutton.layer.cornerRadius = ZOOM(24);
//        _SettingPagebutton.layer.borderColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
//        _SettingPagebutton.layer.borderWidth = ZOOM(3);

        // 设置按钮的背景图片
        UIImage *backgroundImage = [UIImage imageNamed:@"My_image"];
        [_SettingPagebutton setBackgroundImage:backgroundImage forState:UIControlStateNormal];
        
        // 增大按钮触摸面积
        _SettingPagebutton.hitTestEdgeInsets = UIEdgeInsetsMake(-10, 0, -10, 0);
       [_SettingPagebutton addTarget:self action:@selector(gotoSettingPage:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _SettingPagebutton;
}

- (UITextField *)tipText {
    if(!_tipText) {
        _tipText = [[UITextField alloc] init];
        _tipText.keyboardType = UIKeyboardTypeDefault;
        // 创建一个 NSAttributedString 用于设置 placeholder 的字体大小
        NSAttributedString *attributedString = [[NSAttributedString alloc] initWithString:@"点击图标添加弹幕" attributes:@{NSFontAttributeName : [UIFont systemFontOfSize:14]}];
        // 设置 UITextField 的 attributedPlaceholder
        _tipText.attributedPlaceholder = attributedString;
        _tipText.userInteractionEnabled = NO;
    }
    return _tipText;
}

@end
