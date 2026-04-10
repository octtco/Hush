//
//  NSFileManager+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSFileManager (Extension)

+ (NSString *)sandBoxFilePathWithDir:(NSSearchPathDirectory)dir fileName:(NSString *)fileName;
+ (NSString *)cacheFilePathWithName:(NSString *)fileName;
+ (NSString *)documentFilePathWithName:(NSString *)fileName;

+ (id)jsonWithFile:(NSString *)filePath;
+ (void)saveJson:(id)json toFile:(NSString *)filePath;

@end

NS_ASSUME_NONNULL_END
