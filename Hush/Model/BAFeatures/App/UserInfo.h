//
//  UserInfo.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface UserInfo : NSObject

@property(class, nonatomic, readonly) NSString *idfv;
@property(class, nonatomic, readonly) NSString *idfa;
@property(class, nonatomic, readonly) NSString *systemVersion;
@property(class, nonatomic, readonly) NSString *device;
@property(class, nonatomic, readonly) NSString *bundleId;
@property(class, nonatomic, readonly) NSString *appVersion;
@property(class, nonatomic, readonly) NSString *appName;
@property(class, nonatomic, readonly) NSString *localId;    // 获取设备当前地区的代码
@property(class, nonatomic, readonly) NSString *lang;       // 获取设备当前语言的代码
@property(class, nonatomic, readonly) NSString *deviceUUID;

@end

NS_ASSUME_NONNULL_END
