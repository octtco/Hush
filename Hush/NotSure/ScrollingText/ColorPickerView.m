//
//  ColorPickerView.m
//  D7
//
//  Created by 蒙俊竹 on 2024/7/30.
//

#import "ColorPickerView.h"
#import "PrefixHeader.h"

@interface ColorPickerView () <UIPickerViewDataSource, UIPickerViewDelegate>

@property (nonatomic, strong) UIPickerView *colorPicker;
@property (nonatomic, strong) NSArray *colors;

@end

@implementation ColorPickerView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        // 初始化颜色数组
        self.colors = @[
            [UIColor redColor],
            [UIColor orangeColor],
            [UIColor yellowColor],
            [UIColor greenColor],
            [UIColor blueColor],
            [UIColor purpleColor],
            [UIColor blackColor],
            [UIColor whiteColor]
        ];

        // 初始化颜色选择器
        self.colorPicker = [[UIPickerView alloc] initWithFrame:CGRectZero];
        self.colorPicker.dataSource = self;
        self.colorPicker.delegate = self;
        self.colorPicker.backgroundColor = [UIColor whiteColor];
        self.colorPicker.frame = CGRectMake(0, 0, frame.size.width, 200);
        [self addSubview:self.colorPicker];

        // 初始化底部工具栏
        UIView *bottomToolbar = [[UIView alloc] initWithFrame:CGRectMake(0, frame.size.height - 100, frame.size.width, 100)];
        bottomToolbar.backgroundColor = [UIColor whiteColor];
        [self addSubview:bottomToolbar];

        // 初始化取消按钮
        UIButton *cancelButton = [[UIButton alloc] initWithFrame:CGRectMake(10, 10, 100, 40)];
        [cancelButton setTitle:@"取消" forState:UIControlStateNormal];
        [cancelButton setTitleColor:[UIColor grayColor] forState:UIControlStateNormal];
        [cancelButton addTarget:self action:@selector(cancelSelection) forControlEvents:UIControlEventTouchUpInside];
        [bottomToolbar addSubview:cancelButton];

        // 初始化确定按钮
        UIButton *confirmButton = [[UIButton alloc] initWithFrame:CGRectMake(frame.size.width - 110, 10, 100, 40)];
        [confirmButton setTitle:@"确定" forState:UIControlStateNormal];
        confirmButton.layer.cornerRadius = ZOOM(18);
        [confirmButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [confirmButton setBackgroundColor:[UIColor blueColor]];
        [confirmButton addTarget:self action:@selector(confirmSelection) forControlEvents:UIControlEventTouchUpInside];
        [bottomToolbar addSubview:confirmButton];
    }

    return self;
}

- (void)cancelSelection {
    [self removeFromSuperview];
}

- (void)confirmSelection {
    if (self.colorSelectedCallback) {
        NSInteger selectedRow = [self.colorPicker selectedRowInComponent:0];
        UIColor *selectedColor = self.colors[selectedRow];
        self.colorSelectedCallback(selectedColor);
    }
    [self removeFromSuperview];
}

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    return self.colors.count;
}

- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view {
    UILabel *label = (UILabel *)view;
    if (!label) {
        label = [[UILabel alloc] init];
        label.textAlignment = NSTextAlignmentCenter;
        label.backgroundColor = [UIColor clearColor];
    }
    label.textColor = [UIColor whiteColor];
    label.backgroundColor = self.colors[row];
    return label;
}

@end
