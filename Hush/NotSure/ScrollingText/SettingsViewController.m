//
//  SettingsViewController.m
//  D7
//
//  Created by 蒙俊竹 on 2024/7/29.
//

#import "SettingsViewController.h"
#import "ScrollCollectionView.h"
#import "PrefixHeader.h"
#import "ScrollingTextViewController.h"
#import "ShowHeaderView.h"
#import "ColorPickerView.h"
#import "ScrollCollectionCell.h"

@interface SettingsViewController () <ScrollCollectionViewDelegate>

@property (nonatomic, strong) UILabel *textLabel;
@property (nonatomic, strong) UILabel *sizeLabel;
@property (nonatomic, strong) UILabel *speedLabel;

@property (nonatomic, strong) UITextField *text;
@property (nonatomic, strong) UITextField *size;
@property (nonatomic, strong) UITextField *speed;
@property (nonatomic, strong) UIButton *textColor;
@property (nonatomic, strong) UIButton *backgroundColor;
@property (nonatomic, strong) ScrollCollectionView *collectionView;
@property (nonatomic, strong) UIButton *start;
@property (nonatomic, strong) UITextField *tipText;

@property (nonatomic, assign) BOOL isLandscapeEnabled; // 传递横屏/竖屏模式
@property (nonatomic, assign) BOOL isScrollingEnabled; // 传递静止/滚动模式

@property(strong, nonatomic) ShowHeaderView *headerView;

@end

@implementation SettingsViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.text.delegate = self;
    self.size.delegate = self;
    self.speed.delegate = self;
    self.collectionView.delegate = self;
    
    self.isLandscapeEnabled = YES;     // 启用横屏模式
    self.isScrollingEnabled = YES;     // 启用滚动模式
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [textField resignFirstResponder];
    return YES;
}

- (void)loadView {
    [super loadView];
    [self setUpUI];
    [self setUpEvents];
    
    // 创建一个 UIView，并设置其为渐变背景色
    UIView *gradientView = [[UIView alloc] initWithFrame:self.view.bounds];
    gradientView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;

    CAGradientLayer *gradientLayer = [CAGradientLayer layer];
    gradientLayer.frame = gradientView.bounds;
    gradientLayer.colors = @[
        (__bridge id)BACKGROUND_COLOR.CGColor,
        (__bridge id)BACKGROUND_COLOR.CGColor
    ];
    gradientLayer.startPoint = CGPointMake(0.5, 0);
    gradientLayer.endPoint = CGPointMake(0.5, 1);

    // 将 gradientLayer 添加到 gradientView 的 layer 中
    [gradientView.layer insertSublayer:gradientLayer atIndex:0];
    
    // 将这个带有渐变色的 UIView 添加到 view 的最底层
    [self.view insertSubview:gradientView atIndex:0];
}

- (void)setUpUI {
    self.view.backgroundColor = KEEPASS_COLOR_BACKGROUND;
    
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.view addSubview:self.headerView];
    [self.view addSubview:self.textLabel];
    [self.view addSubview:self.text];
    [self.view addSubview:self.sizeLabel];
    [self.view addSubview:self.size];
    [self.view addSubview:self.speedLabel];
    [self.view addSubview:self.speed];
    [self.view addSubview:self.textColor];
    [self.view addSubview:self.backgroundColor];
    [self.view addSubview:self.collectionView];
    [self.view addSubview:self.start];
    [self.view addSubview:self.tipText];
}

- (void)addAllConstraints {
    [_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view);
        make.left.equalTo(self.view);
        make.right.equalTo(self.view);
        make.bottom.equalTo(self.view).offset(ZOOM(-724));
    }];
    
    [_textLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headerView.mas_bottom).offset(ZOOM(28));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(80));
        make.left.equalTo(self.view).offset(ZOOM(16));
    }];
    [_text mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headerView.mas_bottom).offset(ZOOM(28));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(300));
        make.left.equalTo(self.textLabel.mas_right).offset(ZOOM(10));
    }];
    [_sizeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.text.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(80));
        make.left.equalTo(self.view).offset(ZOOM(16));
    }];
    [_size mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.text.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(300));
        make.left.equalTo(self.sizeLabel.mas_right).offset(ZOOM(10));
    }];
    [_speedLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.size.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(80));
        make.left.equalTo(self.view).offset(ZOOM(16));
    }];
    [_speed mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.size.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(300));
        make.left.equalTo(self.speedLabel.mas_right).offset(ZOOM(10));
    }];
    
    
    [_textColor mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.speed.mas_bottom).offset(ZOOM(42));
        make.height.mas_equalTo(ZOOM(44));
        make.width.mas_equalTo(ZOOM(166));
        make.left.equalTo(self.view).offset(ZOOM(16));
    }];
    [_backgroundColor mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.speed.mas_bottom).offset(ZOOM(42));
        make.height.mas_equalTo(ZOOM(44));
        make.width.mas_equalTo(ZOOM(166));
        make.right.equalTo(self.view).offset(ZOOM(-16));
    }];
    [_collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.textColor.mas_bottom).offset(ZOOM(48));
        make.height.mas_equalTo(ZOOM(150));
        make.width.mas_equalTo(ZOOM(343));
        make.left.equalTo(self.view).offset(ZOOM(16));
        make.right.equalTo(self.view).offset(ZOOM(-16));
    }];
    [_start mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.view).offset(ZOOM(-120));
        make.height.mas_equalTo(ZOOM(54));
        make.width.mas_equalTo(ZOOM(343));
        make.centerX.equalTo(self.view);
    }];
    [_tipText mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.start.mas_bottom).offset(ZOOM(10));
        make.height.mas_equalTo(ZOOM(30));
        make.width.mas_equalTo(ZOOM(93));
        make.centerX.equalTo(self.view);
    }];
}


- (void)setUpEvents {
    // 添加显示弹幕按钮的事件监听
    [_start addTarget:self action:@selector(showScrollingText:) forControlEvents:UIControlEventTouchUpInside];
    
    [_textColor addTarget:self action:@selector(colorButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [_backgroundColor addTarget:self action:@selector(colorButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
}


- (void)viewDidAppear:(BOOL)animated {
    [_headerView showAppearAnimation];
}

#pragma mark - 配置方法

- (IBAction)showScrollingText:(id)sender {
    // 收集用户输入的数据
    NSString *text = self.text.text;
    NSString *sizeStr = self.size.text;
    NSString *speedStr = self.speed.text;
    UIColor *textColor = self.textColor.backgroundColor;
    UIColor *backgroundColor = self.backgroundColor.backgroundColor;
    
    // 检查 size 是否为数字
    BOOL isSizeValid = YES;
    for (NSInteger i = 0; i < sizeStr.length; i++) {
        unichar character = [sizeStr characterAtIndex:i];
        if (!isdigit(character)) {
            isSizeValid = NO;
            break;
        }
    }

    // 检查 speed 是否为数字
    BOOL isSpeedValid = YES;
    for (NSInteger i = 0; i < speedStr.length; i++) {
        unichar character = [speedStr characterAtIndex:i];
        if (!isdigit(character)) {
            isSpeedValid = NO;
            break;
        }
    }

    // 如果 size 不是数字或者不在合理范围内 (100 到 300)
    if (!isSizeValid || [sizeStr doubleValue] > 300.0 || [sizeStr doubleValue] < 100.0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"警告" message:@"请输入正确的文字大小（100 到 300）" preferredStyle:UIAlertControllerStyleAlert];
            UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
                // 用户点击确定后重置输入框
                self.size.text = @"";
            }];
            [alert addAction:okAction];
            [self presentViewController:alert animated:YES completion:nil];
            return;
        }

    // 如果 speed 不是数字或者不在合理范围内 (0 到 10)
    if (!isSpeedValid || [speedStr doubleValue] > 10.0 || [speedStr doubleValue] < 0.0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"警告" message:@"请输入正确的滚动速度（0 到 10）" preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
            // 用户点击确定后重置输入框
            self.speed.text = @"";
        }];
        [alert addAction:okAction];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    
    // 将字符串转换为数值
    CGFloat size = [sizeStr doubleValue];
    CGFloat speed = [speedStr doubleValue];

    // 实例化滚动字幕视图控制器
    ScrollingTextViewController *scrollingVC = [[ScrollingTextViewController alloc] init];
    scrollingVC.text = text;
    scrollingVC.size = size;
    scrollingVC.scrollSpeed = speed;
    scrollingVC.textColor = textColor;
    scrollingVC.backgroundColor = backgroundColor;
    scrollingVC.isLandscapeEnabled = self.isLandscapeEnabled; // 传递横屏/竖屏模式
    scrollingVC.isScrollingEnabled = self.isScrollingEnabled;    // 传递静态/滚动模式

    // 将滚动字幕视图控制器显示出来
    scrollingVC.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [self presentViewController:scrollingVC animated:YES completion:nil];
}

- (void)colorButtonTapped:(UIButton *)sender {
    ColorPickerView *colorPicker = [[ColorPickerView alloc] initWithFrame:CGRectMake(0, CGRectGetMaxY(self.view.bounds) - 300, CGRectGetWidth(self.view.bounds), 300)];
    colorPicker.colorSelectedCallback = ^(UIColor *selectedColor) {
        // 当颜色被选定后，改变按钮文字颜色
//        [sender setTitleColor:selectedColor forState:UIControlStateNormal];
        sender.backgroundColor = selectedColor;
    };
    [self.view addSubview:colorPicker];
}

// 设置界面竖屏
- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
    return UIInterfaceOrientationMaskPortrait;
}

#pragma mark - Switch按钮

- (void)buttonShouldUpdate:(id)sender {
    // 用来获得所有cell的btn的开关情况
    NSArray *cells = _collectionView.visibleCells;
    ScrollCollectionCell *cell_0 = cells[0];
    ScrollCollectionCell *cell_1 = cells[1];
    ScrollCollectionCell *cell_2 = cells[2];
    ScrollCollectionCell *cell_3 = cells[3];
    
    // 如果是下面四个button发来的消息，改变他们的选中状态
    if ([sender isKindOfClass:[UISwitch class]]) {
        UISwitch *clickedSwitch = sender;
        
        // 根据点击的 UISwitch 来调整其他 UISwitch 的状态
        if (clickedSwitch.tag == 0) {
            cell_1.btn.on = !clickedSwitch.on;
            self.isLandscapeEnabled = clickedSwitch.on;     // 启用横屏模式
        } else if (clickedSwitch.tag == 1) {
            cell_0.btn.on = !clickedSwitch.on;
            self.isLandscapeEnabled = !clickedSwitch.on;    // 启用竖屏模式
        } else if (clickedSwitch.tag == 2) {
            cell_3.btn.on = !clickedSwitch.on;
            self.isScrollingEnabled = !clickedSwitch.on;    // 静态弹幕
        } else if (clickedSwitch.tag == 3) {
            cell_2.btn.on = !clickedSwitch.on;
            self.isScrollingEnabled = clickedSwitch.on;     // 滚动弹幕
        }
        
        // 检查 0 号和 1 号 UISwitch 是否都未被选中
        if (!cell_0.btn.on && !cell_1.btn.on) {
            clickedSwitch.on = !clickedSwitch.on;
            return;
        }
        
        // 检查 2 号和 3 号 UISwitch 是否都未被选中
        if (!cell_2.btn.on && !cell_3.btn.on) {
            clickedSwitch.on = !clickedSwitch.on;
            return;
        }
    }
}


#pragma mark - 懒加载

- (ShowHeaderView *)headerView {
    if (_headerView == nil) {
        _headerView = [[ShowHeaderView alloc] init];
        _headerView.titleLabel.text = @"滚动弹幕";
    }
    return _headerView;
}

- (UILabel *)textLabel {
    if(!_textLabel) {
        _textLabel = [[UILabel alloc] init];
        _textLabel.text = @"弹幕内容：";
    }
    return _textLabel;
}

- (UITextField *)text {
    if(!_text) {
        _text = [[UITextField alloc] init];
        _text.placeholder = @"请输入弹幕内容";
        _text.keyboardType = UIKeyboardTypeDefault;
    }
    return _text;
}

- (UILabel *)sizeLabel {
    if(!_sizeLabel) {
        _sizeLabel = [[UILabel alloc] init];
        _sizeLabel.text = @"文字大小：";
    }
    return _sizeLabel;
}

- (UITextField *)size {
    if(!_size) {
        _size = [[UITextField alloc] init];
        _size.placeholder = @"请输入文字大小(数字100~300之间)";
        _size.keyboardType = UIKeyboardTypeDefault;
    }
    return _size;
}

- (UILabel *)speedLabel {
    if(!_speedLabel) {
        _speedLabel = [[UILabel alloc] init];
        _speedLabel.text = @"滚动速度：";
    }
    return _speedLabel;
}

- (UITextField *)speed {
    if(!_speed) {
        _speed = [[UITextField alloc] init];
        _speed.placeholder = @"请输入滚动速度(数字10以内)";
        _speed.keyboardType = UIKeyboardTypeDefault;
    }
    return _speed;
}

- (UIButton *)textColor {
    if(!_textColor) {
        _textColor = [[UIButton alloc] init];
        [_textColor setTitle:@"文本颜色" forState:UIControlStateNormal];
        [_textColor setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
        _textColor.layer.backgroundColor = [UIColor colorWithRed:230/255.0 green:230/255.0 blue:230/255.0 alpha:1].CGColor;
        _textColor.layer.cornerRadius = ZOOM(22);
    }
    return _textColor;
}

- (UIButton *)backgroundColor {
    if(!_backgroundColor) {
        _backgroundColor = [[UIButton alloc] init];
        [_backgroundColor setTitle:@"背景颜色" forState:UIControlStateNormal];
        [_backgroundColor setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
        _backgroundColor.layer.backgroundColor = [UIColor colorWithRed:230/255.0 green:230/255.0 blue:230/255.0 alpha:1].CGColor;
        _backgroundColor.layer.cornerRadius = ZOOM(22);
    }
    return _backgroundColor;
}
  
- (ScrollCollectionView *)collectionView {
    if(!_collectionView) {
        _collectionView = [[ScrollCollectionView alloc] init];
    }
    return _collectionView;
}

- (UIButton *)start {
    if(!_start) {
        _start = [[UIButton alloc] init];
        [_start setTitle:@"显示弹幕" forState:UIControlStateNormal];
        
        CAGradientLayer *gl = [CAGradientLayer layer];
        gl.frame = CGRectMake(0,0,ZOOMW(343),ZOOM(54));
        gl.startPoint = CGPointMake(0, 0.5);
        gl.endPoint = CGPointMake(1, 0.5);
        gl.locations = @[@(0), @(1.0f)];
        gl.colors = @[(__bridge id)BUTTON_COLOR.CGColor, (__bridge id)BUTTON_COLOR.CGColor];
        gl.shadowColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:0.1].CGColor;
        gl.shadowOffset = CGSizeMake(0,2);
        gl.shadowOffset = CGSizeMake(0,2);
        gl.shadowOpacity = 1;
        gl.shadowRadius = 8;
        gl.cornerRadius = ZOOM(27);
        [_start.layer addSublayer:gl];
        
        _start.layer.backgroundColor = [UIColor clearColor].CGColor;
        _start.layer.cornerRadius = ZOOM(12);
        
    }
    return _start;
}

- (UITextField *)tipText {
    if(!_tipText) {
        _tipText = [[UITextField alloc] init];
        _tipText.keyboardType = UIKeyboardTypeDefault;
        // 创建一个 NSAttributedString 用于设置 placeholder 的字体大小
        NSAttributedString *attributedString = [[NSAttributedString alloc] initWithString:@"双击可关闭弹幕" attributes:@{NSFontAttributeName : [UIFont systemFontOfSize:14]}];
        // 设置 UITextField 的 attributedPlaceholder
        _tipText.attributedPlaceholder = attributedString;
        _tipText.userInteractionEnabled = NO;
    }
    return _tipText;
}


@end
