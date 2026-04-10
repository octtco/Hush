//
//  UserInfo.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_MAIN

#import "UserInfo.h"
#import <AdSupport/AdSupport.h>
#import <sys/utsname.h>
#import "UIDevice+YYAdd.h"
#import "SAMKeychain/SAMKeychain.h"

#define WEBOX_ACCOUNT_UUID @"uuid"

NSString * __attribute__((weak)) ABBridge_GetAppCodeName(void)
{
    return @"";
}

@implementation UserInfo

+ (NSString *)idfa {
    return [ASIdentifierManager sharedManager].advertisingIdentifier.UUIDString;
}

+ (NSString *)idfv {
    return [UIDevice currentDevice].identifierForVendor.UUIDString;;
}

+ (NSString *)systemVersion {
    return [UIDevice currentDevice].systemVersion;
}

+ (NSString *)device {
    struct utsname systemInfo;
    uname(&systemInfo);
    return [NSString stringWithCString:systemInfo.machine encoding:NSUTF8StringEncoding];
}

+ (NSString *)bundleId {
    return [NSBundle mainBundle].infoDictionary[@"CFBundleIdentifier"];
}

+ (NSString *)appVersion {
    return [NSBundle mainBundle].infoDictionary[@"CFBundleShortVersionString"];
}

+ (NSString *)appName {
    return [NSBundle mainBundle].infoDictionary[@"CFBundleDisplayName"];
}

+ (NSString *)localId {
    return [[NSLocale currentLocale] objectForKey:NSLocaleIdentifier];
}

+ (NSString *)lang {
    return [NSBundle mainBundle].preferredLocalizations[0];
}

+ (NSString *)deviceUUID {
    NSError *error = nil;
    NSString *uuid = [SAMKeychain passwordForService:ABBridge_GetAppCodeName() account:WEBOX_ACCOUNT_UUID error:&error];
    if (!uuid || (error && error.code == errSecItemNotFound)) {
        CFUUIDRef uuidRef = CFUUIDCreate(kCFAllocatorDefault);
        CFStringRef strRef = CFUUIDCreateString(kCFAllocatorDefault, uuidRef);
        uuid = (__bridge_transfer NSString *)strRef;
        CFRelease(uuidRef);
        [SAMKeychain setPassword:uuid forService:ABBridge_GetAppCodeName() account:WEBOX_ACCOUNT_UUID];
    }
    return uuid;
}


@end

#endif
