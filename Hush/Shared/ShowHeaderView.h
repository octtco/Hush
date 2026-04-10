//
//  ShowHeaderView.h
//  D2PwdBook
//
//  Created by xzkj on 2024/3/8.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface ShowHeaderView : UIView

// 最左上角的大叉按钮
@property(strong, nonatomic) UIButton *returnButton;
@property(strong, nonatomic) UIButton *deleteButton;

// 最上面的名字
@property(strong, nonatomic) UILabel *titleLabel;

// 最右上角的按钮，只对对话界面开放
@property(strong, nonatomic) UIButton *editButton;

-(void)showAppearAnimation;

@end

NS_ASSUME_NONNULL_END
