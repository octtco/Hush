//
//  D5PwdAddTableView.h
//  white_weboxaa
//
//  Created by xzkj on 2024/2/22.
//

#import <UIKit/UIKit.h>
#import "D5PwdAccountDelegate.h"


NS_ASSUME_NONNULL_BEGIN
@class D5PwdAccountModel;

@interface D5PwdAddTableView : UITableView
///这个属性是为editAccount界面准备的
@property(strong, nonatomic) D5PwdAccountModel *account;
// 要显示的所有帐号,为删除cell准备的
@property(strong, nonatomic) NSMutableArray<D5PwdAccountModel *> *accounts;

@property(strong, nonatomic) UIButton *deleteButton;

@property (strong, nonatomic) NSIndexPath *selectedIndexPath; //cell点击标记
//声明一个指向代理对象的指针变量，遵循Eat,协议一般使用弱引,若用强引用，会造成双向代理死锁问题
@property (nonatomic, weak) id <D5PwdAccountDelegate> buttondelegate;
@end

NS_ASSUME_NONNULL_END
