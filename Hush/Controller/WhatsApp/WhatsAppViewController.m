//
//  WhatsAppViewController.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "WhatsAppViewController.h"
#import "PrefixHeader.h"
#import <WebKit/WebKit.h>

#if ENABLE_ADS

#import <BUAdSDK/BUAdSDK.h>
#import "AdManager.h"

@interface WhatsAppViewController () <WKNavigationDelegate, BUNativeExpressBannerViewDelegate>

@property(strong, nonatomic) BUNativeExpressBannerView *bannerAdView;
@property(assign, nonatomic) CGFloat bannerAdHeight;

#else

@interface WhatsAppViewController () <WKNavigationDelegate>

#endif

@property (nonatomic, strong) WKWebView *webView;

@end

@implementation WhatsAppViewController

- (instancetype)init {
    self = [super init];
    if (self) {


#if ENABLE_ADS

        self.bannerAdHeight = ZOOM(75);
        
#endif
        
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    
    // 导航栏下水平线
    UIView *lineView = [[UIView alloc] initWithFrame:CGRectMake(0, CGRectGetMaxY(self.navigationController.navigationBar.frame), self.view.frame.size.width, 1)];
    lineView.backgroundColor = RGBA(51, 51, 51, 0.1);
    [self.view addSubview:lineView];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
    // 初始化 WebView
    WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
    self.webView = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:config];
    self.webView.navigationDelegate = self;
    
    self.webView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    // 保持桌面版User-Agent
    NSString *userAgent = @"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36";
    [self.webView setCustomUserAgent:userAgent];
    
    [self.view addSubview:self.webView];
    
    // 加载WhatsApp网页版
    [self loadWhatsAppWebPage];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    if (self.webView) {
        [self.webView stopLoading];
        self.webView.navigationDelegate = nil;
        [self.webView removeFromSuperview];
        self.webView = nil;
    }
}

#if ENABLE_ADS

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self groMoreBannerAdLoad]; // 加载banner广告
}

#endif


#pragma mark - 核心修改部分

// 加载WhatsApp网页版
- (void)loadWhatsAppWebPage {
    NSURL *url = [NSURL URLWithString:@"https://web.whatsapp.com/"];
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url
                                          cachePolicy:NSURLRequestReloadIgnoringLocalCacheData
                                      timeoutInterval:3.0]; // 超时设为3秒
    [self.webView loadRequest:request];
}

// 重试
- (void)reloadWebPage {
    [self.webView stopLoading];
    [self loadWhatsAppWebPage];
}

#pragma mark - WKNavigationDelegate Methods

// 代理方法
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
    NSLog(@"页面加载完成: %@", webView.URL);
    
    NSString *jsString =
            @"var meta = document.createElement('meta');"
            @"meta.name = 'viewport';"
            @"meta.content = 'width=device-width, initial-scale=0.7, maximum-scale=1.0, minimum-scale=0.1, user-scalable=no';"
            @"document.head.appendChild(meta);";
    
    // 添加JS注入检测二维码元素
    [webView evaluateJavaScript:jsString
              completionHandler:^(id _Nullable result, NSError * _Nullable error) {
        if ([result isEqualToString:@"CANVAS"]) {
            NSLog(@"二维码界面加载成功");
        }
    }];
}

- (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(WKNavigation *)navigation withError:(NSError *)error {
    NSLog(@"加载失败: %@", error.localizedDescription);
    
    // 地区限制检测
    if (error.code == NSURLErrorNotConnectedToInternet ||
        error.code == NSURLErrorTimedOut) {
        [self _showAlertWithTitle:@"Connection Issue"
                         message:@"\nPlease check network connection"];
    } else {
        [self _showAlertWithTitle:@"Access Restricted"
                         message:@"Service unavailable in your region, try VPN"];
    }
    
}

// 提示方法
- (void)_showAlertWithTitle:(NSString *)title message:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title
                                                                   message:message
                                                            preferredStyle:UIAlertControllerStyleAlert];
    
    [alert addAction:[UIAlertAction actionWithTitle:@"Check Settings"
                                              style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction * _Nonnull action) {
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString]];
    }]];
    
    [alert addAction:[UIAlertAction actionWithTitle:@"Close" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

#if ENABLE_ADS

# pragma mark - GroMore BannerAd

/******** Banner广告配置 *********/
- (void)groMoreBannerAdLoad {
    // 先去除上次展示的广告
    [self.bannerAdView removeFromSuperview];

    // 重新配置广告并加载
    CGFloat bannerHeight = self.bannerAdHeight;
    CGFloat bannerWidth = [UIScreen mainScreen].bounds.size.width;
    CGSize adSize = CGSizeMake(bannerWidth, bannerHeight);
    BUAdSlot *slot = [[BUAdSlot alloc] init];
    slot.ID = [AdManager sharedManager].adModel.bannerSlotId;
    BUNativeExpressBannerView *bannerView = [[BUNativeExpressBannerView alloc] initWithSlot:slot rootViewController:self adSize:adSize];
    bannerView.delegate = self;
    self.bannerAdView = bannerView;
    [self.bannerAdView loadAdData];
}


# pragma mark - BUMNativeExpressBannerViewDelegate

/******** Banner广告回调处理 *********/

// 广告加载成功
- (void)nativeExpressBannerAdViewDidLoad:(BUNativeExpressBannerView *)bannerAdView {
    NSLog(@"banner广告加载成功");
    // 广告加载成功后添加到视图中
    [self.view addSubview:bannerAdView];

    // 设置广告视图的位置和大小
    bannerAdView.translatesAutoresizingMaskIntoConstraints = NO;    //关闭自动调整大小掩码转换

    // 左边对齐
    NSLayoutConstraint *leftConstraint = [NSLayoutConstraint constraintWithItem:bannerAdView
                                                                       attribute:NSLayoutAttributeLeft
                                                                       relatedBy:NSLayoutRelationEqual
                                                                          toItem:self.view
                                                                       attribute:NSLayoutAttributeLeft
                                                                      multiplier:1.0
                                                                        constant:0];
    // 右边对齐
    NSLayoutConstraint *rightConstraint = [NSLayoutConstraint constraintWithItem:bannerAdView
                                                                       attribute:NSLayoutAttributeRight
                                                                       relatedBy:NSLayoutRelationEqual
                                                                          toItem:self.view
                                                                       attribute:NSLayoutAttributeRight
                                                                      multiplier:1.0
                                                                        constant:0];
    // 底部对齐，距离底部 self.bannerAdHeight + ZOOM(2) 像素
    NSLayoutConstraint *topConstraint = [NSLayoutConstraint constraintWithItem:bannerAdView
                                                                       attribute:NSLayoutAttributeTop
                                                                       relatedBy:NSLayoutRelationEqual
                                                                          toItem:self.view.safeAreaLayoutGuide
                                                                       attribute:NSLayoutAttributeBottom
                                                                      multiplier:1.0
                                                                        constant:-(self.bannerAdHeight + ZOOM(2))];
    // 高度为 self.bannerAdHeight 像素
    NSLayoutConstraint *heightConstraint = [NSLayoutConstraint constraintWithItem:bannerAdView
                                                                         attribute:NSLayoutAttributeHeight
                                                                         relatedBy:NSLayoutRelationEqual
                                                                            toItem:nil
                                                                         attribute:NSLayoutAttributeNotAnAttribute
                                                                        multiplier:1.0
                                                                          constant:self.bannerAdHeight];

    // 添加约束
    [self.view addConstraints:@[leftConstraint, rightConstraint, topConstraint, heightConstraint]];
}

// 广告加载失败
- (void)nativeExpressBannerAdView:(BUNativeExpressBannerView *)bannerAdView didLoadFailWithError:(NSError *)error {
    NSLog(@"banner广告加载失败：%@", error.localizedDescription);
}

// 广告已经展示
- (void)nativeExpressBannerAdViewDidBecomeVisible:(BUNativeExpressBannerView *)bannerAdView {
    NSLog(@"banner广告已经展示");
}

// 广告被点击
- (void)nativeExpressBannerAdViewDidClick:(BUNativeExpressBannerView *)bannerAdView {
    NSLog(@"banner广告被点击");
}

// 用户选择了负反馈信息
- (void)nativeExpressBannerAdView:(BUNativeExpressBannerView *)bannerAdView dislikeWithReason:(NSArray<BUDislikeWords *> *)filterwords {
}

// 广告视图被移除
- (void)nativeExpressBannerAdViewDidRemoved:(BUNativeExpressBannerView *)nativeExpressAdView {
    NSLog(@"banner广告视图被移除");
}

- (void)nativeExpressBannerAdNeedLayoutUI:(BUNativeExpressBannerView *)bannerAd canvasView:(BUMCanvasView *)canvasView {
    // 仅在使用自渲染混出时会回调这个方法
    // 在该方法中实现UI渲染
    // 从canvasView中获取UI展示的数据，创建UI控件，添加到canvasView中
}

#endif
@end
