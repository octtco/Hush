//
//  NSObject+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSObject (Extension)

+ (instancetype) modelWithJsonFile:(NSString *)filePath;
- (void) writeToJsonFile:(NSString *)filePath;

@end

NS_ASSUME_NONNULL_END
