//
//  FocusViewController.m
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/27.
//

#import "FocusViewController.h"
#import "TimeSetView.h"
#import "FocusManager.h"

typedef NS_ENUM(NSInteger, FocusPhase) {
    FocusPhaseIdle,
    FocusPhaseFocusing,
    FocusPhaseResting
};

@interface FocusViewController ()

@property (nonatomic, strong) UILabel *countDownLabel;
@property (nonatomic, strong) TimeSetView *focusTime;
@property (nonatomic, strong) TimeSetView *restTime;
@property (nonatomic, strong) UIButton *actionButton;
@property (nonatomic, strong) UIView *resultView;
@property (nonatomic, strong) UIImageView *coinImageView;
@property (nonatomic, strong) UIProgressView *processProgress;
@property (nonatomic, strong) UILabel *processLabel;
@property (nonatomic, strong) UILabel *tipLabel;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, assign) NSInteger remainingSeconds;
@property (nonatomic, assign) NSInteger focusMinutes;
@property (nonatomic, assign) NSInteger restMinutes;
@property (nonatomic, assign) FocusPhase phase;
@property (nonatomic, assign) BOOL isRunning;

@end

@implementation FocusViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupNavigation];
    [self setupUI];
    self.focusMinutes = [self.focusTime currentValue];
    self.restMinutes = [self.restTime currentValue];
    self.phase = FocusPhaseIdle;
    self.isRunning = NO;
    [self updateCountdownLabelWithSeconds:self.focusMinutes * 60];
    [self.actionButton addTarget:self action:@selector(startFocus) forControlEvents:UIControlEventTouchUpInside];
    __weak typeof(self) weakSelf = self;
    self.focusTime.onValueChanged = ^(NSInteger value) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        strongSelf.focusMinutes = value;
        if (strongSelf.phase == FocusPhaseIdle) {
            [strongSelf updateCountdownLabelWithSeconds:value * 60];
        }
    };
    self.restTime.onValueChanged = ^(NSInteger value) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        strongSelf.restMinutes = value;
    };
    self.processProgress.userInteractionEnabled = NO;
    [self updateCoinsUI];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(updateCoinsUI) name:FocusManagerDidUpdateCoinsNotification object:nil];
}

- (void)setupNavigation {
    self.title = @"Messa a fuoco";
    UIBarButtonItem *closeItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemClose target:self action:@selector(closePage)];
    self.navigationItem.leftBarButtonItem = closeItem;
}

- (void)closePage {
    if (self.presentingViewController || self.navigationController.presentingViewController) {
        [self dismissViewControllerAnimated:YES completion:nil];
        return;
    }
    [self.navigationController popViewControllerAnimated:YES];
}

#pragma mark - setup UI

- (void)setupUI {
    self.view.backgroundColor = RGB(236, 236, 236);
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.view addSubview:self.countDownLabel];
    [self.view addSubview:self.focusTime];
    [self.view addSubview:self.restTime];
    [self.view addSubview:self.actionButton];
    [self.view addSubview:self.resultView];
    [self.resultView addSubview:self.coinImageView];
    [self.resultView addSubview:self.processProgress];
    [self.resultView addSubview:self.processLabel];
    [self.view addSubview:self.tipLabel];
}

- (void)addAllConstraints {
    [self.countDownLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(ZOOM(18));
        make.centerX.equalTo(self.view);
    }];
    
    [self.focusTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(12));
        make.right.equalTo(self.view).offset(ZOOM(-12));
        make.top.equalTo(self.countDownLabel.mas_bottom).offset(ZOOM(18));
        make.height.mas_equalTo(ZOOM(97));
    }];
    
    [self.restTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.focusTime);
        make.right.equalTo(self.focusTime);
        make.top.equalTo(self.focusTime.mas_bottom).offset(ZOOM(12));
        make.height.mas_equalTo(ZOOM(97));
    }];
    
    [self.actionButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(12));
        make.right.equalTo(self.view).offset(ZOOM(-12));
        make.top.equalTo(self.restTime.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(48));
    }];
    
    [self.resultView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(12));
        make.right.equalTo(self.view).offset(ZOOM(-12));
        make.top.equalTo(self.actionButton.mas_bottom).offset(ZOOM(16));
        make.height.mas_equalTo(ZOOM(116));
    }];
    
    [self.coinImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.resultView).offset(ZOOM(14));
        make.top.equalTo(self.resultView).offset(ZOOM(16));
        make.width.height.mas_equalTo(ZOOM(20));
    }];
    
    [self.processProgress mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.resultView).offset(ZOOM(14));
        make.right.equalTo(self.resultView).offset(ZOOM(-14));
        make.top.equalTo(self.coinImageView.mas_bottom).offset(ZOOM(14));
        make.height.mas_equalTo(ZOOM(6));
    }];
    
    [self.processLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.resultView).offset(ZOOM(14));
        make.top.equalTo(self.processProgress.mas_bottom).offset(ZOOM(10));
    }];
    
    [self.tipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(12));
        make.right.equalTo(self.view).offset(ZOOM(-12));
        make.top.equalTo(self.resultView.mas_bottom).offset(ZOOM(14));
    }];
}

#pragma mark - timer

- (void)startFocus {
    if (self.isRunning) return;
    self.isRunning = YES;
    [self.actionButton setTitle:@"Concentrazione" forState:UIControlStateNormal];
    [self.focusTime setControlsEnabled:NO];
    [self.restTime setControlsEnabled:NO];
    [self startTimerWithSeconds:self.focusMinutes * 60 phase:FocusPhaseFocusing];
}

- (void)startTimerWithSeconds:(NSInteger)seconds phase:(FocusPhase)phase {
    self.phase = phase;
    self.remainingSeconds = seconds;
    [self.timer invalidate];
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(timerTick) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
    [self updateCountdownLabelWithSeconds:self.remainingSeconds];
}

- (void)timerTick {
    if (self.remainingSeconds <= 0) {
        [self.timer invalidate];
        self.timer = nil;
        if (self.phase == FocusPhaseFocusing) {
            [self.actionButton setTitle:@"Riposo" forState:UIControlStateNormal];
            [self startTimerWithSeconds:self.restMinutes * 60 phase:FocusPhaseResting];
        } else if (self.phase == FocusPhaseResting) {
            self.phase = FocusPhaseIdle;
            self.isRunning = NO;
            [self.actionButton setTitle:@"Inizio" forState:UIControlStateNormal];
            [self.focusTime setControlsEnabled:YES];
            [self.restTime setControlsEnabled:YES];
            [self updateCountdownLabelWithSeconds:self.focusMinutes * 60];
            [self handleFocusFinished];
            [self updateCoinsUI];
        }
        return;
    }
    self.remainingSeconds -= 1;
    [self updateCountdownLabelWithSeconds:self.remainingSeconds];
}

- (void)handleFocusFinished {
    if (self.focusMinutes >= 25) {
        if ([FocusManager sharedManager].focusCoins < 70) {
            [[FocusManager sharedManager] addCoins:MIN(5, 70 - [FocusManager sharedManager].focusCoins)];
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Complimenti" message:@"Sessione completata, +5 monete Focus." preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            [self presentViewController:alert animated:YES completion:nil];
        } else {
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Monete Focus al massimo" message:@"Hai raggiunto il limite di 70 monete Focus. Vai alla home per sbloccare i suoni." preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            [self presentViewController:alert animated:YES completion:nil];
        }
    } else {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sessione completata" message:[NSString stringWithFormat:@"Hai completato %ld minuti. Le monete Focus si ottengono solo da 25 minuti in su.", (long)self.focusMinutes] preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    }
}

- (void)updateCountdownLabelWithSeconds:(NSInteger)seconds {
    NSInteger m = seconds / 60;
    NSInteger s = seconds % 60;
    self.countDownLabel.text = [NSString stringWithFormat:@"%02ld:%02ld", (long)m, (long)s];
}

- (void)updateCoinsUI {
    NSInteger coins = [FocusManager sharedManager].focusCoins;
    self.processProgress.progress = coins / 70.0f;
    self.processLabel.text = [NSString stringWithFormat:@"Monete Focus ottenute: %ld/70", (long)coins];
}

#pragma mark - lazy load

- (UILabel *)countDownLabel {
    if (!_countDownLabel) {
        _countDownLabel = [[UILabel alloc] init];
        _countDownLabel.text = @"25:00";
        _countDownLabel.textColor = RGBA(245, 151, 72, 1);
        _countDownLabel.font = [UIFont boldSystemFontOfSize:ZOOM(62)];
    }
    return _countDownLabel;
}

- (TimeSetView *)focusTime {
    if (!_focusTime) {
        _focusTime = [[TimeSetView alloc] initWithTitle:@"Tempo di concentrazione" number:@"25"];
    }
    return _focusTime;
}

- (TimeSetView *)restTime {
    if (!_restTime) {
        _restTime = [[TimeSetView alloc] initWithTitle:@"Tempo di riposo" number:@"5"];
    }
    return _restTime;
}

- (UIButton *)actionButton {
    if (!_actionButton) {
        _actionButton = [[UIButton alloc] init];
        _actionButton.backgroundColor = RGBA(245, 151, 72, 1);
        _actionButton.layer.cornerRadius = ZOOM(24);
        [_actionButton setTitle:@"Inizio" forState:UIControlStateNormal];
        [_actionButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _actionButton.titleLabel.font = [UIFont systemFontOfSize:ZOOM(18) weight:UIFontWeightSemibold];
    }
    return _actionButton;
}

- (UIView *)resultView {
    if (!_resultView) {
        _resultView = [[UIView alloc] init];
        _resultView.backgroundColor = RGB(246, 246, 246);
        _resultView.layer.cornerRadius = ZOOM(14);
        _resultView.layer.masksToBounds = YES;
    }
    return _resultView;
}

- (UIImageView *)coinImageView {
    if (!_coinImageView) {
        _coinImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"A_focusCoin"]];
    }
    return _coinImageView;
}

- (UIProgressView *)processProgress {
    if (!_processProgress) {
        _processProgress = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
        _processProgress.progressTintColor = RGBA(245, 151, 72, 1);
        _processProgress.trackTintColor = RGB(230, 230, 230);
        _processProgress.layer.cornerRadius = ZOOM(3);
        _processProgress.layer.masksToBounds = YES;
    }
    return _processProgress;
}

- (UILabel *)processLabel {
    if (!_processLabel) {
        _processLabel = [[UILabel alloc] init];
        _processLabel.textColor = RGB(120, 120, 120);
        _processLabel.font = [UIFont systemFontOfSize:ZOOM(14)];
        _processLabel.text = @"Monete Focus ottenute: 0/70";
    }
    return _processLabel;
}

- (UILabel *)tipLabel {
    if (!_tipLabel) {
        _tipLabel = [[UILabel alloc] init];
        _tipLabel.textColor = RGB(136, 136, 136);
        _tipLabel.font = [UIFont systemFontOfSize:ZOOM(14)];
        _tipLabel.numberOfLines = 0;
        _tipLabel.text = @"Suggerimenti: 1. Completa una sessione di concentrazione per ottenere +5 monete Focus. 2. La sessione deve durare almeno 25 minuti per essere valida.";
    }
    return _tipLabel;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self.timer invalidate];
    self.timer = nil;
}

@end
