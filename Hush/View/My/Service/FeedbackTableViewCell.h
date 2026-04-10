//
//  FeedbackTableViewCell.h
//  Nook
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>
#import "FeedbackModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface FeedbackTableViewCell : UITableViewCell

#if ENABLE_FEEDBACK

@property (nonatomic, copy, nullable) void (^onImageSizeUpdate)(CGSize imageSize);
@property (nonatomic, copy, nullable) void (^onImageTap)(UIImage *image);

- (void)configureWithText:(NSString *)text isSender:(BOOL)isSender;
- (void)configureWithImageURL:(NSString *)imageURL isSender:(BOOL)isSender;
- (void)configureWithImageURL:(NSString *)imageURL imageSize:(CGSize)imageSize isSender:(BOOL)isSender;

#else

// 初始化方法
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(nullable NSString *)identifier;
- (void)configureWithMessage:(FeedbackModel *)message iconSendImage:(UIImage*)sicon iconReceiveImage:(UIImage*)ricon;
- (void)configureWithImageURL:(NSString *)imageURL isSender:(BOOL)isSender;

#endif

@end

NS_ASSUME_NONNULL_END
