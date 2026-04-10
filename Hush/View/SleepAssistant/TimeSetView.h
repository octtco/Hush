//
//  TimeSetView.h
//  EchoNest
//
//  Created by 蒙俊竹 on 2025/11/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface TimeSetView : UIView

@property (nonatomic, copy) NSString *number;
@property (nonatomic, copy) void (^onValueChanged)(NSInteger value);

- (instancetype)initWithTitle:(NSString *)title number:(NSString *)number;
-(NSInteger)currentValue;
-(void)setCurrentValue:(NSInteger)value;
-(void)setControlsEnabled:(BOOL)enabled;

@end

NS_ASSUME_NONNULL_END
