//
//  Common.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>
#import "UserInfo.h"
#import "PrefixHeader.h"

// NSLog only in debug mode.
//#ifdef DEBUG
//#define NSLog(...) NSLog(__VA_ARGS__)
//#else
//#define NSLog(...)
//#endif

// NSLog pretty printed. (only in mode debug)
#ifdef DEBUG
#define NSLog(FORMAT, ...) fprintf(stderr,"%s\n",[[NSString stringWithFormat:FORMAT, ##__VA_ARGS__] UTF8String]);
#else
#define NSLog(...)
#endif

extern NSNotificationName KeePassAccountChangedNotificationName;
