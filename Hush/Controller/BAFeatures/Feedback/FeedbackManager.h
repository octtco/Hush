//
//  FeedbackManager.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_FEEDBACK

#import <Foundation/Foundation.h>
#import "FeedbackModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface FeedbackManager : NSObject

+ (instancetype)sharedManager;
- (void)fetchRecentFeedbacksWithCount:(NSInteger)count from:(NSInteger)fromId completion:(WBFeedbackListCallback)completion;
- (void)sendFeedbackText:(NSString *)content completion:(WBFeedbackListCallback)completion;
- (void)sendFeedbackImage:(NSURL *)imageURL completion:(WBFeedbackListCallback)completion;
/// 拉取客服最新消息（返回映射后的模型）
- (void)pullLatestFeedbacksWithCount:(NSInteger)count completion:(WBFeedbackListCallback)completion;

@end

NS_ASSUME_NONNULL_END

#endif
