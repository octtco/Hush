//
//  NetworkManager.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_MAIN

#import "PrefixHeader.h"
#import <Foundation/Foundation.h>
#import "FeedbackModel.h"

NS_ASSUME_NONNULL_BEGIN

// 定义回调类型
typedef void (^WBNetworkBaseCallback)(id _Nullable json, NSError * _Nullable error);
typedef void (^WBFeedbackListCallback)(NSArray<FeedbackModel *> * _Nullable feedbacks, NSError * _Nullable error);

@interface NetworkManager : NSObject

@property (nonatomic, strong) NSString *baseURL;

+ (instancetype _Nullable)sharedManager;

/// 通用POST请求方法
- (void)POST:(NSString *_Nullable )path params:(NSDictionary *_Nullable )params callback:(WBNetworkBaseCallback _Nullable )callback;

/// 通用GET请求方法
- (void)GET:(NSString *_Nullable )path params:(NSDictionary *_Nullable )params callback:(WBNetworkBaseCallback _Nullable )callback;

/// Aface 初始化接口（返回原始 JSON）
- (void)afaceInitWithDeviceUUID:(NSString *_Nullable)deviceUUID bundleId:(NSString *_Nullable)bundleId systemVersion:(NSString *_Nullable)systemVersion callback:(WBNetworkBaseCallback _Nullable )callback;
/// 获取客服历史聊天记录
- (void)getRecentFeedbacksWithCount:(NSInteger)count from:(NSInteger)fromId callback:(WBNetworkBaseCallback)callback;
/// 获取客服最新聊天记录
- (void)pullFeedbacksWithCount:(NSInteger)count callback:(WBNetworkBaseCallback)callback;
/// 发送客服消息
- (void)sendMessageToFeedback:(NSString *)content imageURL:(NSURL * _Nullable)imageURL callback:(WBNetworkBaseCallback)callback;

@end

NS_ASSUME_NONNULL_END


#endif
