//
//  Common.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "Common.h"

NSNotificationName KeePassAccountChangedNotificationName = @"KeePassAccountChangedNotification";

NSString *getFilePathInSandBox(NSSearchPathDirectory dir, NSString *fileName) {
    NSString *dirPath = NSSearchPathForDirectoriesInDomains(dir, NSUserDomainMask, YES)[0];
    return [dirPath stringByAppendingPathComponent:fileName];
}

NSString *getFilePathInDocument(NSString *fileName) {
    return getFilePathInSandBox(NSDocumentDirectory, fileName);
}

NSString *getFilePathInCache(NSString *fileName) {
    return getFilePathInSandBox(NSCachesDirectory, fileName);
}

id getJsonWithFile(NSString *filePath) {
    NSFileManager *manager = [NSFileManager defaultManager];
    if (![manager fileExistsAtPath:filePath]) {
        return nil;
    }
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    if (data == nil) {
        return nil;
    }
    return [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableContainers error:nil];
}

void saveJsonToFile(NSString *filePath) {
    
}


