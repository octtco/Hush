//
//  ScrollingTextViewController.h
//  D7
//
//  Created by 蒙俊竹 on 2024/7/29.
//

#import <UIKit/UIKit.h>

@protocol ScrollingTextViewControllerDelegate <NSObject>


@end

@interface ScrollingTextViewController : UIViewController <UIScrollViewDelegate>

@property (nonatomic, assign) id<ScrollingTextViewControllerDelegate> delegate;

@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) NSString *text;
@property (assign) CGFloat size;
@property (assign) CGFloat scrollSpeed; // 用于控制滚动速度
@property (nonatomic, strong) UIColor *textColor;
@property (nonatomic, strong) UIColor *backgroundColor;

@property (nonatomic, assign) BOOL isLandscapeEnabled;  // 横屏/竖屏模式
@property (nonatomic, assign) BOOL isScrollingEnabled;  // 静态/滚动模式

@end
