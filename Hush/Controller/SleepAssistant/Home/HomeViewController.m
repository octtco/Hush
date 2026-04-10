//
//  HomeViewController.m
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/27.
//

#import "HomeViewController.h"
#import "FocusManager.h"
#import "FocusViewController.h"
#import <AVFoundation/AVFoundation.h>

#if ENABLE_ADS
#import <BUAdSDK/BUAdSDK.h>
#import "AdManager.h"

@interface HomeViewController () <AVAudioPlayerDelegate, BUNativeExpressBannerViewDelegate>

@property(strong, nonatomic) BUNativeExpressBannerView *bannerAdView;
@property(assign, nonatomic) CGFloat bannerAdHeight;

#else

@interface HomeViewController () <AVAudioPlayerDelegate>

#endif

@property (nonatomic, strong) NSArray<NSDictionary *> *items;
@property (nonatomic, assign) NSInteger currentIndex;
@property (nonatomic, strong) UIImageView *cardView;
@property (nonatomic, strong) UIImageView *mainImageView;
@property (nonatomic, strong) UIImageView *lockImageView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *descriptionLabel;
@property (nonatomic, strong) UIButton *previousButton;
@property (nonatomic, strong) UIButton *playButton;
@property (nonatomic, strong) UIButton *nextButton;
@property (nonatomic, strong) UIView *unlockContainerView;
@property (nonatomic, strong) UILabel *unlockHintLabel;
@property (nonatomic, strong) UIButton *unlockButton;
@property (nonatomic, strong) AVAudioPlayer *audioPlayer;
@property (nonatomic, assign) BOOL isPlaying;

@end

@implementation HomeViewController

- (instancetype)init {
    self = [super init];
    if (self) {
#if ENABLE_ADS
        self.bannerAdHeight = ZOOM(75);
#endif
        self.currentIndex = 0;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    UIImage *image = [[UIImage imageNamed:@"A_gotoFocus"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIBarButtonItem *goButton = [[UIBarButtonItem alloc] initWithImage:image
                                                                 style:UIBarButtonItemStylePlain
                                                                target:self
                                                                action:@selector(gotoFocus)];
    self.navigationItem.rightBarButtonItem = goButton;
    [self setupItems];
    [self setupUI];
    [self refreshContent];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(focusCoinsDidUpdate) name:FocusManagerDidUpdateCoinsNotification object:nil];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
#if ENABLE_ADS
    [self groMoreBannerAdLoad];
#endif
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self stopAudio];
}

#pragma mark - setup

- (void)setupItems {
    self.items = @[
        @{
            @"id": @"rain",
            @"title": @"Pioggia leggera",
            @"desc": @"Il dolce suono della pioggia rilassa la mente",
            @"image_unlocked": @"A_rain_image",
            @"image_locked": @"A_rain_image",
            @"audio": @"Light rain",
            @"requiredCoins": @(0)
        },
        @{
            @"id": @"fire",
            @"title": @"Falo",
            @"desc": @"Il suono caldo del fuoco crea un'atmosfera serena",
            @"image_unlocked": @"A_fire_image",
            @"image_locked": @"A_fire_image_locked",
            @"audio": @"Bonfire",
            @"requiredCoins": @(10)
        },
        @{
            @"id": @"wave",
            @"title": @"Onde",
            @"desc": @"Le onde lente accompagnano un riposo profondo",
            @"image_unlocked": @"A_wave_image",
            @"image_locked": @"A_wave_image_locked",
            @"audio": @"Waves",
            @"requiredCoins": @(15)
        }
    ];
}

- (void)setupUI {
    self.view.backgroundColor = RGB(235, 235, 235);
    
    UILabel *hintLabel = [[UILabel alloc] init];
    hintLabel.text = @"Scegli i tuoi momenti di tranquillita";
    hintLabel.textColor = RGB(102, 102, 102);
    hintLabel.font = [UIFont systemFontOfSize:ZOOM(14) weight:UIFontWeightRegular];
    
    [self.view addSubview:hintLabel];
    [self.view addSubview:self.cardView];
    [self.cardView addSubview:self.mainImageView];
    [self.cardView addSubview:self.lockImageView];
    [self.cardView addSubview:self.titleLabel];
    [self.cardView addSubview:self.descriptionLabel];
    [self.view addSubview:self.previousButton];
    [self.view addSubview:self.playButton];
    [self.view addSubview:self.nextButton];
    [self.view addSubview:self.unlockContainerView];
    [self.unlockContainerView addSubview:self.unlockHintLabel];
    [self.unlockContainerView addSubview:self.unlockButton];
    
    [hintLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(ZOOM(16));
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(ZOOM(12));
    }];
    
    [self.cardView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(hintLabel.mas_bottom).offset(ZOOM(10));
        make.centerX.equalTo(self.view);
        make.width.mas_equalTo(ZOOMW(343));
        make.height.mas_equalTo(ZOOM(319));
    }];
    
    [self.mainImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.cardView).offset(ZOOM(10));
        make.centerX.equalTo(self.cardView);
        make.width.mas_equalTo(ZOOMW(323));
        make.height.mas_equalTo(ZOOM(239));
    }];
    
    [self.lockImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.mainImageView);
        make.width.height.mas_equalTo(ZOOM(54));
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.mainImageView.mas_bottom).offset(ZOOM(12));
        make.centerX.equalTo(self.cardView);
        make.left.greaterThanOrEqualTo(self.cardView).offset(ZOOM(16));
        make.right.lessThanOrEqualTo(self.cardView).offset(ZOOM(-16));
    }];
    
    [self.descriptionLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(ZOOM(6));
        make.centerX.equalTo(self.cardView);
        make.left.equalTo(self.cardView).offset(ZOOM(20));
        make.right.equalTo(self.cardView).offset(ZOOM(-20));
    }];
    
    [self.playButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.cardView.mas_bottom).offset(ZOOM(14));
        make.centerX.equalTo(self.view);
        make.width.height.mas_equalTo(ZOOM(64));
    }];
    
    [self.previousButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.playButton);
        make.right.equalTo(self.playButton.mas_left).offset(ZOOM(-22));
        make.width.height.mas_equalTo(ZOOM(64));
    }];
    
    [self.nextButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.playButton);
        make.left.equalTo(self.playButton.mas_right).offset(ZOOM(22));
        make.width.height.mas_equalTo(ZOOM(64));
    }];
    
    [self.unlockContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.playButton.mas_bottom).offset(ZOOM(22));
        make.left.equalTo(self.view).offset(ZOOM(12));
        make.right.equalTo(self.view).offset(ZOOM(-12));
        make.height.mas_equalTo(ZOOM(58));
    }];
    
    [self.unlockHintLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.unlockContainerView).offset(ZOOM(14));
        make.centerY.equalTo(self.unlockContainerView);
        make.right.lessThanOrEqualTo(self.unlockButton.mas_left).offset(ZOOM(-10));
    }];
    
    [self.unlockButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.unlockContainerView).offset(ZOOM(-6));
        make.centerY.equalTo(self.unlockContainerView);
        make.width.mas_equalTo(ZOOM(92));
        make.height.mas_equalTo(ZOOM(38));
    }];
}

#pragma mark - actions

- (void)gotoFocus {
    FocusViewController *fVC = [[FocusViewController alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:fVC];
    nav.modalPresentationStyle = UIModalPresentationFullScreen;
    [self presentViewController:nav animated:YES completion:nil];
}

- (void)showPreviousItem {
    if (self.items.count == 0) return;
    [self stopAudio];
    self.currentIndex = (self.currentIndex - 1 + self.items.count) % self.items.count;
    [self refreshContent];
}

- (void)showNextItem {
    if (self.items.count == 0) return;
    [self stopAudio];
    self.currentIndex = (self.currentIndex + 1) % self.items.count;
    [self refreshContent];
}

- (void)playButtonTapped {
    NSDictionary *item = [self currentItem];
    if (![self isCurrentItemUnlocked]) {
        [self tryUnlockCurrentItem];
        return;
    }
    if (self.isPlaying) {
        [self stopAudio];
        return;
    }
    [self playAudioForItem:item];
}

- (void)unlockButtonTapped {
    [self tryUnlockCurrentItem];
}

- (void)focusCoinsDidUpdate {
    [self refreshContent];
}

#pragma mark - content

- (NSDictionary *)currentItem {
    if (self.items.count == 0) return @{};
    return self.items[self.currentIndex];
}

- (BOOL)isCurrentItemUnlocked {
    NSDictionary *item = [self currentItem];
    NSInteger requiredCoins = [item[@"requiredCoins"] integerValue];
    if (requiredCoins <= 0) return YES;
    return [[FocusManager sharedManager] isContentUnlocked:item[@"id"]];
}

- (void)refreshContent {
    NSDictionary *item = [self currentItem];
    BOOL isUnlocked = [self isCurrentItemUnlocked];
    NSString *imageName = isUnlocked ? item[@"image_unlocked"] : item[@"image_locked"];
    NSInteger requiredCoins = [item[@"requiredCoins"] integerValue];
    
    self.mainImageView.image = [UIImage imageNamed:imageName];
    self.titleLabel.text = item[@"title"];
    self.descriptionLabel.text = item[@"desc"];
    self.lockImageView.hidden = isUnlocked;
    self.unlockContainerView.hidden = isUnlocked;
    self.unlockHintLabel.text = [NSString stringWithFormat:@"Per sbloccarlo: 25 minuti e %ld monete Focus", (long)requiredCoins];
    [self updatePlayButton];
}

- (void)tryUnlockCurrentItem {
    NSDictionary *item = [self currentItem];
    NSInteger requiredCoins = [item[@"requiredCoins"] integerValue];
    if (requiredCoins <= 0) {
        return;
    }
    if ([[FocusManager sharedManager] hasEnoughCoins:requiredCoins]) {
        [[FocusManager sharedManager] deductCoins:requiredCoins];
        [[FocusManager sharedManager] unlockContent:item[@"id"]];
        [self refreshContent];
        [self showUnlockSuccessAlert];
        return;
    }
    [self showInsufficientCoinsAlert];
}

#pragma mark - audio

- (void)playAudioForItem:(NSDictionary *)item {
    NSString *audioName = item[@"audio"];
    if (audioName.length == 0) return;
    NSURL *audioURL = [[NSBundle mainBundle] URLForResource:audioName withExtension:@"mp3"];
    if (!audioURL) {
        [SVProgressHUD showErrorWithStatus:@"File audio non trovato"];
        return;
    }
    
    AVAudioSession *session = [AVAudioSession sharedInstance];
    NSError *sessionError = nil;
    [session setCategory:AVAudioSessionCategoryPlayback withOptions:AVAudioSessionCategoryOptionMixWithOthers error:&sessionError];
    [session setActive:YES error:&sessionError];
    if (sessionError) {
        [SVProgressHUD showErrorWithStatus:@"Riproduzione audio non riuscita"];
        return;
    }
    
    NSError *error = nil;
    self.audioPlayer = [[AVAudioPlayer alloc] initWithContentsOfURL:audioURL error:&error];
    if (error) {
        [SVProgressHUD showErrorWithStatus:@"Riproduzione audio non riuscita"];
        return;
    }
    self.audioPlayer.delegate = self;
    self.audioPlayer.numberOfLoops = -1;
    [self.audioPlayer prepareToPlay];
    [self.audioPlayer play];
    self.isPlaying = YES;
    [self updatePlayButton];
}

- (void)stopAudio {
    [self.audioPlayer stop];
    self.audioPlayer = nil;
    self.isPlaying = NO;
    [self updatePlayButton];
}

- (void)updatePlayButton {
    NSString *imageName = self.isPlaying ? @"A_pause" : @"A_play";
    [self.playButton setImage:[UIImage imageNamed:imageName] forState:UIControlStateNormal];
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    [self stopAudio];
}

#pragma mark - alert

- (void)showInsufficientCoinsAlert {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Monete Focus insufficienti"
                                                                   message:@"Le monete Focus non bastano. Completa una sessione e riprova."
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"Vai alla concentrazione" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        [self gotoFocus];
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)showUnlockSuccessAlert {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sblocco completato"
                                                                   message:@"Ora puoi riprodurre questo suono."
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - views

- (UIImageView *)cardView {
    if (!_cardView) {
        _cardView = [[UIImageView alloc] init];
        _cardView.backgroundColor = [UIColor whiteColor];
        _cardView.layer.cornerRadius = ZOOM(18);
        _cardView.layer.masksToBounds = YES;
        _cardView.userInteractionEnabled = YES;
    }
    return _cardView;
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

- (UIImageView *)lockImageView {
    if (!_lockImageView) {
        _lockImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"A_lock"]];
        _lockImageView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _lockImageView;
}

- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.textColor = RGB(51, 51, 51);
        _titleLabel.font = [UIFont boldSystemFontOfSize:ZOOM(18)];
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}

- (UILabel *)descriptionLabel {
    if (!_descriptionLabel) {
        _descriptionLabel = [[UILabel alloc] init];
        _descriptionLabel.textColor = RGB(153, 153, 153);
        _descriptionLabel.font = [UIFont systemFontOfSize:ZOOM(13)];
        _descriptionLabel.textAlignment = NSTextAlignmentCenter;
        _descriptionLabel.numberOfLines = 2;
    }
    return _descriptionLabel;
}

- (UIButton *)previousButton {
    if (!_previousButton) {
        _previousButton = [[UIButton alloc] init];
        [_previousButton setImage:[UIImage imageNamed:@"A_left"] forState:UIControlStateNormal];
        [_previousButton addTarget:self action:@selector(showPreviousItem) forControlEvents:UIControlEventTouchUpInside];
    }
    return _previousButton;
}

- (UIButton *)playButton {
    if (!_playButton) {
        _playButton = [[UIButton alloc] init];
        [_playButton setImage:[UIImage imageNamed:@"A_play"] forState:UIControlStateNormal];
        [_playButton addTarget:self action:@selector(playButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return _playButton;
}

- (UIButton *)nextButton {
    if (!_nextButton) {
        _nextButton = [[UIButton alloc] init];
        [_nextButton setImage:[UIImage imageNamed:@"A_right"] forState:UIControlStateNormal];
        [_nextButton addTarget:self action:@selector(showNextItem) forControlEvents:UIControlEventTouchUpInside];
    }
    return _nextButton;
}

- (UIView *)unlockContainerView {
    if (!_unlockContainerView) {
        _unlockContainerView = [[UIView alloc] init];
        _unlockContainerView.backgroundColor = [UIColor whiteColor];
        _unlockContainerView.layer.cornerRadius = ZOOM(29);
        _unlockContainerView.layer.borderWidth = 1;
        _unlockContainerView.layer.borderColor = RGBA(245, 151, 72, 1).CGColor;
    }
    return _unlockContainerView;
}

- (UILabel *)unlockHintLabel {
    if (!_unlockHintLabel) {
        _unlockHintLabel = [[UILabel alloc] init];
        _unlockHintLabel.textColor = RGB(51, 51, 51);
        _unlockHintLabel.font = [UIFont systemFontOfSize:ZOOM(11)];
        _unlockHintLabel.numberOfLines = 2;
    }
    return _unlockHintLabel;
}

- (UIButton *)unlockButton {
    if (!_unlockButton) {
        _unlockButton = [[UIButton alloc] init];
        _unlockButton.backgroundColor = RGBA(245, 151, 72, 1);
        _unlockButton.layer.cornerRadius = ZOOM(19);
        [_unlockButton setTitle:@"Sbloccare" forState:UIControlStateNormal];
        [_unlockButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _unlockButton.titleLabel.font = [UIFont systemFontOfSize:ZOOM(13) weight:UIFontWeightSemibold];
        [_unlockButton addTarget:self action:@selector(unlockButtonTapped) forControlEvents:UIControlEventTouchUpInside];
    }
    return _unlockButton;
}

#if ENABLE_ADS

#pragma mark - banner

- (void)groMoreBannerAdLoad {
    [self.bannerAdView removeFromSuperview];
    CGFloat bannerWidth = [UIScreen mainScreen].bounds.size.width;
    CGSize adSize = CGSizeMake(bannerWidth, self.bannerAdHeight);
    BUAdSlot *slot = [[BUAdSlot alloc] init];
    slot.ID = [AdManager sharedManager].adModel.bannerSlotId;
    self.bannerAdView = [[BUNativeExpressBannerView alloc] initWithSlot:slot rootViewController:self adSize:adSize];
    self.bannerAdView.delegate = self;
    [self.bannerAdView loadAdData];
}

- (void)nativeExpressBannerAdViewDidLoad:(BUNativeExpressBannerView *)bannerAdView {
    [self.view addSubview:bannerAdView];
    bannerAdView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [bannerAdView.leftAnchor constraintEqualToAnchor:self.view.leftAnchor],
        [bannerAdView.rightAnchor constraintEqualToAnchor:self.view.rightAnchor],
        [bannerAdView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor],
        [bannerAdView.heightAnchor constraintEqualToConstant:self.bannerAdHeight]
    ]];
}

- (void)nativeExpressBannerAdView:(BUNativeExpressBannerView *)bannerAdView didLoadFailWithError:(NSError *)error {
    NSLog(@"Banner ad load failed: %@", error.localizedDescription);
}

- (void)nativeExpressBannerAdViewDidBecomeVisible:(BUNativeExpressBannerView *)bannerAdView {}
- (void)nativeExpressBannerAdViewDidClick:(BUNativeExpressBannerView *)bannerAdView {}
- (void)nativeExpressBannerAdView:(BUNativeExpressBannerView *)bannerAdView dislikeWithReason:(NSArray<BUDislikeWords *> *)filterwords {}
- (void)nativeExpressBannerAdViewDidRemoved:(BUNativeExpressBannerView *)nativeExpressAdView {}
- (void)nativeExpressBannerAdNeedLayoutUI:(BUNativeExpressBannerView *)bannerAd canvasView:(BUMCanvasView *)canvasView {}

#endif

@end
