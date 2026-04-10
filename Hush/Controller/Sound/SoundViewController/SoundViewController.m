//
//  SoundViewController.m
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/27.
//

#import "SoundViewController.h"
#import <AVFoundation/AVFoundation.h>

@interface SoundViewController () <AVAudioPlayerDelegate>

@property (nonatomic, strong) UIImageView *backgroundImageView;
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UIImageView *mainImageView;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *descriptionLabel;
@property (nonatomic, strong) UIButton *playOrPauseButton;
@property (nonatomic, strong) UIView *soundView;
@property (nonatomic, strong) UIImageView *soundIcon;
@property (nonatomic, strong) UILabel *soundLabel;
@property (nonatomic, strong) UISlider *volumeSlider;
@property (nonatomic, strong) AVAudioPlayer *audioPlayer;
@property (nonatomic, assign) BOOL isPlaying;

@end

@implementation SoundViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = self.titleText ?: @"";
    UIImage *backImg = [UIImage imageNamed:@"A_back"];
    if (backImg) {
        UIImage *returnImage = [[backImg imageByResizeToSize:CGSizeMake(ZOOM(24), ZOOM(24)) contentMode:UIViewContentModeScaleAspectFit] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
        self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:returnImage style:UIBarButtonItemStylePlain target:self action:@selector(returnButtonClicked)];
    }
    [self setupUI];
    self.backgroundImageView.image = [UIImage imageNamed:(self.backgroundImageName ?: @"")];
    self.mainImageView.image = [UIImage imageNamed:(self.mainImageName ?: @"")];
    self.subtitleLabel.text = self.titleText ?: @"";
    self.descriptionLabel.text = self.descriptionText ?: @"";
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    // 配置导航栏外观
    UINavigationBar *navigationBar = self.navigationController.navigationBar;
    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithTransparentBackground];
    appearance.shadowColor = nil;
    appearance.shadowImage = [UIImage new];
    NSDictionary *titleAttributes = @{
        NSForegroundColorAttributeName: [UIColor whiteColor],
        NSFontAttributeName: [UIFont boldSystemFontOfSize:ZOOM(18)]
    };
    appearance.titleTextAttributes = titleAttributes;
    
    // 应用于不同场景
    navigationBar.standardAppearance = appearance;
    navigationBar.scrollEdgeAppearance = appearance; // 对滚动边缘也生效
    if (@available(iOS 15.0, *)) {
        navigationBar.compactScrollEdgeAppearance = appearance;
    }
    
    navigationBar.translucent = YES;    // 确保导航栏本身是半透明的
    
    if (self.isPlaying && self.audioPlayer) {
        [self.audioPlayer play];
    }
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    if (self.audioPlayer) {
        [self.audioPlayer stop];
        self.audioPlayer = nil;
    }
}


#pragma mark - setup UI

- (void)setupUI {
    self.view.backgroundColor = RGB(230, 230, 230);
    [self addAllSubviews];
    [self addAllConstraints];
}

- (void)addAllSubviews {
    [self.view addSubview:self.backgroundImageView];
    [self.view addSubview:self.containerView];
    [self.containerView addSubview:self.mainImageView];
    [self.containerView addSubview:self.subtitleLabel];
    [self.containerView addSubview:self.descriptionLabel];
    [self.view addSubview:self.playOrPauseButton];
    [self.view addSubview:self.soundView];
    [self.soundView addSubview:self.soundIcon];
    [self.soundView addSubview:self.soundLabel];
    [self.soundView addSubview:self.volumeSlider];
}

- (void)addAllConstraints {
    [_backgroundImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [_containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view).offset(ZOOM(148));
        make.left.equalTo(self.view).offset(ZOOM(32));
        make.right.equalTo(self.view).offset(ZOOM(-32));
        make.height.mas_equalTo(ZOOM(319));
    }];
    
    [_mainImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.containerView).inset(ZOOM(10));
        make.height.mas_equalTo(ZOOM(239));
    }];
    
    [_subtitleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.mainImageView.mas_bottom).offset(ZOOM(10));
//        make.centerX.equalTo(self.containerView);
        make.left.equalTo(self.mainImageView).offset(ZOOM(10));
    }];
    
    [_descriptionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.subtitleLabel.mas_bottom).offset(ZOOM(4));
//        make.centerX.equalTo(self.containerView);
        make.left.equalTo(self.mainImageView).offset(ZOOM(10));
    }];
    
    [_playOrPauseButton mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.top.equalTo(self.containerView.mas_bottom).offset(ZOOM(44));
//        make.centerX.equalTo(self.view);
        make.center.equalTo(self.mainImageView);
        make.width.height.mas_equalTo(ZOOM(64));
    }];
    
    [_soundView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(32));
        make.right.equalTo(self.view).offset(ZOOM(-32));
        make.top.equalTo(self.containerView.mas_bottom).offset(ZOOM(60));
        make.height.mas_equalTo(ZOOM(97));
    }];
    
    [_soundIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.soundView).offset(ZOOM(21));
        make.left.equalTo(self.soundView).offset(ZOOMW(108));
        make.width.height.mas_equalTo(ZOOM(24));
    }];
    
    [_soundLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.soundIcon.mas_right).offset(ZOOM(8));
        make.centerY.equalTo(self.soundIcon);
    }];
    
    [_volumeSlider mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.soundIcon.mas_bottom).offset(ZOOM(16));
        make.left.equalTo(self.soundView).offset(ZOOM(16));
        make.right.equalTo(self.soundView).offset(ZOOM(-16));
        make.height.mas_equalTo(ZOOM(16));
    }];
}


#pragma mark - events

- (void)volumeSliderValueChanged:(UISlider *)slider {
    float volume = slider.value;
    NSLog(@"Volume changed to: %.2f", volume);
    if (self.audioPlayer) {
        self.audioPlayer.volume = volume;
    }
}

// 当系统音量变化时更新UI
- (void)systemVolumeChanged:(NSNotification *)notification {
    float systemVolume = [[[notification userInfo] objectForKey:@"AVSystemController_AudioVolumeNotificationParameter"] floatValue];
    self.volumeSlider.value = systemVolume;
}

- (void)playOrPauseButtonClicked {
    if (self.isPlaying) {
        // 暂停播放
        [self.audioPlayer pause];
        self.isPlaying = NO;
        [_playOrPauseButton setBackgroundImage:[UIImage imageNamed:@"A_play"] forState:UIControlStateNormal];
    } else {
        // 播放音频
        NSString *audioName = @"";
        if ([self.title isEqual:@"小雨淅淅"]) {
            audioName = @"Light rain";
        } else if([self.title isEqual:@"篝火"]){
            audioName = @"Bonfire";
        } else if([self.title isEqual:@"海浪"]){
            audioName = @"Waves";
        } else if([self.title isEqual:@"指尖键盘"]){
            audioName = @"keyboard tapping";
        }
        [self playAudioWithFilename:audioName];
    }
}

- (void)playAudioWithFilename:(NSString *)filename {
    if (!filename || filename.length == 0) {
        NSLog(@"No filename provided for audio playback");
        return;
    }
    
    // 查找音频文件
    NSString *cleanFilename = [filename stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSURL *audioURL = [[NSBundle mainBundle] URLForResource:cleanFilename withExtension:@"mp3"];

    if (!audioURL) {
        [SVProgressHUD showErrorWithStatus:@"Audio file not found"];
        return;
    }
    
    AVAudioSession *session = [AVAudioSession sharedInstance];
    NSError *sessionError = nil;
    [session setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionMixWithOthers error:&sessionError];
    if (sessionError) {
        [SVProgressHUD showErrorWithStatus:@"Audio session configuration failed"];
        return;
    }
    [session setActive:YES error:&sessionError];
    if (sessionError) {
        [SVProgressHUD showErrorWithStatus:@"Audio session activation failed"];
        return;
    }

    NSError *error = nil;
    self.audioPlayer = [[AVAudioPlayer alloc] initWithContentsOfURL:audioURL error:&error];
    if (error) {
        NSLog(@"Error initializing audio player: %@", error.localizedDescription);
        [SVProgressHUD showErrorWithStatus:@"Failed to initialize audio player"];
        return;
    }
    
    self.audioPlayer.delegate = self;
    self.audioPlayer.volume = self.volumeSlider.value;
    self.audioPlayer.numberOfLoops = -1;
    [self.audioPlayer prepareToPlay];
    [self.audioPlayer play];
    
    self.isPlaying = YES;
    [_playOrPauseButton setBackgroundImage:[UIImage imageNamed:@"A_pause"] forState:UIControlStateNormal];
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    self.isPlaying = NO;
    [_playOrPauseButton setBackgroundImage:[UIImage imageNamed:@"A_play"] forState:UIControlStateNormal];
}

- (void)returnButtonClicked {
    if (self.isPlaying && self.audioPlayer) {
        [self.audioPlayer stop];
        self.isPlaying = NO;
    }
    [self dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - lazy load

- (UIImageView *)backgroundImageView {
    if (!_backgroundImageView) {
        _backgroundImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];
    }
    return _backgroundImageView;
}

- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [[UIView alloc] init];
        _containerView.backgroundColor = [UIColor whiteColor];
        _containerView.layer.cornerRadius = ZOOM(16);
    }
    return _containerView;
}

- (UIImageView *)mainImageView {
    if (!_mainImageView) {
        _mainImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@""]];
    }
    return _mainImageView;
}

- (UILabel *)subtitleLabel {
    if (!_subtitleLabel) {
        _subtitleLabel = [[UILabel alloc] init];
        _subtitleLabel.textColor = RGB(51, 51, 51);
        _subtitleLabel.font = [UIFont boldSystemFontOfSize:ZOOM(20)];
        _subtitleLabel.numberOfLines = 1;
    }
    return _subtitleLabel;
}

- (UILabel *)descriptionLabel {
    if (!_descriptionLabel) {
        _descriptionLabel = [[UILabel alloc] init];
        _descriptionLabel.textColor = RGB(102, 102, 102);
        _descriptionLabel.font = [UIFont systemFontOfSize:ZOOM(16)];
        _descriptionLabel.numberOfLines = 1;
    }
    return _descriptionLabel;
}

- (UIButton *)playOrPauseButton {
    if (!_playOrPauseButton) {
        _playOrPauseButton = [[UIButton alloc] init];
        _playOrPauseButton.backgroundColor = [UIColor clearColor];
        [_playOrPauseButton setBackgroundImage:[UIImage imageNamed:@"A_play"] forState:UIControlStateNormal];
        [_playOrPauseButton addTarget:self action:@selector(playOrPauseButtonClicked) forControlEvents:UIControlEventTouchUpInside];
    }
    return _playOrPauseButton;
}

- (UIView *)soundView {
    if (!_soundView) {
        _soundView = [[UIView alloc] init];
        _soundView.backgroundColor = [UIColor whiteColor];
        _soundView.layer.cornerRadius = ZOOM(20);
        _soundView.hidden = YES;
    }
    return _soundView;
}

- (UIImageView *)soundIcon {
    if (!_soundIcon) {
        _soundIcon = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"A_sound_icon"]];
    }
    return _soundIcon;
}

- (UILabel *)soundLabel {
    if (!_soundLabel) {
        _soundLabel = [[UILabel alloc] init];
        _soundLabel.text = @"Volume";
        _soundLabel.textColor = RGB(51, 51, 51);
        _soundLabel.font = [UIFont boldSystemFontOfSize:ZOOM(18)];
    }
    return _soundLabel;
}

- (UISlider *)volumeSlider {
    if (!_volumeSlider) {
        _volumeSlider = [[UISlider alloc] init];
        _volumeSlider.minimumValue = 0.0f;
        _volumeSlider.maximumValue = 1.0f;
        _volumeSlider.value = 0.5f;
        _volumeSlider.minimumTrackTintColor = RGBA(217, 159, 50, 1);
        _volumeSlider.maximumTrackTintColor = RGB(153, 153, 153);
        [_volumeSlider setThumbImage:[UIImage imageNamed:@"A_slider_thumb"] forState:UIControlStateNormal];
        [_volumeSlider addTarget:self action:@selector(volumeSliderValueChanged:) forControlEvents:UIControlEventValueChanged];
    }
    return _volumeSlider;
}


@end
