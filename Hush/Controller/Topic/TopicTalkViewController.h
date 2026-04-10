//
//  TopicTalkViewController.h
//  AiChat
//
//  Created by 芯竹 on 2024/11/7.
//

#import <UIKit/UIKit.h>
#import "AccountDelegate.h"
#import "ShowHeaderView.h"
#import "PrefixHeader.h"
#import "AccountModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface TopicTalkViewController : UIViewController
@property(strong, nonatomic) ShowHeaderView *headerView;
@property (strong, nonatomic) NSString *name;
@property (assign, nonatomic) NSInteger aiID;
@property(strong, nonatomic) UIImage *iconimage; // 头像
@property(strong, nonatomic) NSString *Identity;
@property (nonatomic, strong) NSString *options;

- (instancetype)initWithAccount:(AccountModel *)account Data:(NSString *)options;

@end


NS_ASSUME_NONNULL_END
