//
//  ColorPickerView.h
//  D7
//
//  Created by 蒙俊竹 on 2024/7/30.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^colorSelectedBlock)(UIColor *);

@interface ColorPickerView : UIView

@property (nonatomic, copy) colorSelectedBlock colorSelectedCallback;

- (instancetype)initWithFrame:(CGRect)frame;

@end

NS_ASSUME_NONNULL_END
