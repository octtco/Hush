//
//  D5PwdAddCell.h
//  white_weboxaa
//
//  Created by xzkj on 2024/2/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

// 这是AddAccount的界面
@interface D5PwdAddCell : UITableViewCell


// 输入框
@property(strong, nonatomic) UITextField *textField;
// 右边的accessory，可以设为眼睛或者向下的箭头
@property(strong, nonatomic) UIButton *accessoryButton;
@property(strong, nonatomic) UILabel *nameLabel;

@end

NS_ASSUME_NONNULL_END
