//
//  SettingViewController.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "SettingViewController.h"
#import "FeedbackModel.h"


@interface SettingViewController ()

@property(nonatomic, strong) UIView *clearView;
@property(nonatomic, strong) UILabel *clearLabel;
@property(nonatomic, strong) UIImageView *goView_1;
@property(nonatomic, strong) UIView *iniView;
@property(nonatomic, strong) UILabel *iniLabel;
@property(nonatomic, strong) UIImageView *goView_2;
@property(nonatomic, strong) UIButton *iniButton;

@end

@implementation SettingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Impostazioni";
    UIImage *backImg = [UIImage imageNamed:@"A_back"];
    if (backImg) {
        UIImage *returnImage = [[backImg imageByResizeToSize:CGSizeMake(ZOOM(24), ZOOM(24)) contentMode:UIViewContentModeScaleAspectFit] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
        self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:returnImage style:UIBarButtonItemStylePlain target:self action:@selector(returnButtonClicked)];
    }
    [self setupUI];
}


#pragma mark - setupUI

- (void)setupUI {
    self.view.backgroundColor = BACKGROUND_COLOR;
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.view addSubview:self.clearView];
    [self.clearView addSubview:self.clearLabel];
    [self.clearView addSubview:self.goView_1];
    [self.view addSubview:self.iniView];
    [self.iniView addSubview:self.iniLabel];
    [self.iniView addSubview:self.goView_2];
    [self.view addSubview:self.iniButton];
}

- (void)addAllConstraints {
    [_clearView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view).offset(ZOOMW(20));
        make.left.right.equalTo(self.view).inset(ZOOMW(16));
        make.height.mas_equalTo(ZOOMW(64));
    }];
    
    [_clearLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.clearView);
        make.left.equalTo(self.clearView).offset(ZOOMW(16));
    }];
    
    [_goView_1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.clearView);
        make.right.equalTo(self.clearView).offset(ZOOMW(-16));
    }];
    
    [_iniView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.clearView.mas_bottom).offset(ZOOMW(16));
        make.left.right.equalTo(self.view).inset(ZOOMW(16));
        make.height.mas_equalTo(ZOOMW(64));
    }];
    
    [_iniLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.iniView);
        make.left.equalTo(self.iniView).offset(ZOOMW(16));
    }];
    
    [_goView_2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.iniView);
        make.right.equalTo(self.iniView).offset(ZOOMW(-16));
    }];
    
    [_iniButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.clearView);
        make.height.mas_equalTo(ZOOMW(64));
        make.top.equalTo(self.clearView.mas_bottom).offset(ZOOMW(16));
    }];
}


#pragma mark - events

- (void)returnButtonClicked {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)inistate {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Cancella tutta la cronologia chat" message:@"Una volta cancellata, la cronologia non puo essere recuperata." preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *cancel = [UIAlertAction actionWithTitle:@"Annulla" style:UIAlertActionStyleCancel handler:nil];
    UIAlertAction *confirm = [UIAlertAction actionWithTitle:@"Conferma" style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
        
#if ENABLE_FEEDBACK
        
#else
        [FeedbackModel clearMsgs];
#endif
        
        [SVProgressHUD showSuccessWithStatus:@"Cancellazione completata"];
        [SVProgressHUD dismissWithDelay:0.5];
        [[NSNotificationCenter defaultCenter] postNotificationName:@"Init" object:nil];
        [self dismissViewControllerAnimated:YES completion:nil];
    }];
    [alert addAction:cancel];
    [alert addAction:confirm];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)clearSuccess {
    [SVProgressHUD showSuccessWithStatus:@"Cancellazione completata"];
    [SVProgressHUD dismissWithDelay:0.5];
}


#pragma mark - lazy

- (UIView *)clearView {
    if (_clearView == nil) {
        _clearView = [[UIView alloc] init];
        _clearView.backgroundColor = WHITE_COLOR;
        _clearView.layer.cornerRadius = ZOOMW(16);
        UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(clearSuccess)];
        tapGesture.cancelsTouchesInView = NO; // 不取消其他触摸事件
        [self.clearView addGestureRecognizer:tapGesture];
    }
    return _clearView;
}

- (UILabel *)clearLabel {
    if (_clearLabel == nil) {
        _clearLabel = [[UILabel alloc] init];
        _clearLabel.text = @"Svuota cache";
    }
    return _clearLabel;
}

- (UIImageView *)goView_1 {
    if (_goView_1 == nil) {
        _goView_1 = [[UIImageView alloc] init];
        _goView_1.image = [UIImage imageNamed:@"A_go"];
    }
    return _goView_1;
}

- (UIView *)iniView {
    if (_iniView == nil) {
        _iniView = [[UIView alloc] init];
        _iniView.backgroundColor = RGBA(245, 245, 245, 1);
        _iniView.layer.cornerRadius = ZOOMW(16);
        UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(inistate)];
        tapGesture.cancelsTouchesInView = NO; // 不取消其他触摸事件
        _iniView.hidden = YES;
        [self.iniView addGestureRecognizer:tapGesture];
    }
    return _iniView;
}

- (UILabel *)iniLabel {
    if (_iniLabel == nil) {
        _iniLabel = [[UILabel alloc] init];
        _iniLabel.text = @"Cancella tutta la cronologia chat";
    }
    return _iniLabel;
}

- (UIImageView *)goView_2 {
    if (_goView_2 == nil) {
        _goView_2 = [[UIImageView alloc] init];
        _goView_2.image = [UIImage imageNamed:@"A_go"];
    }
    return _goView_2;
}


@end
