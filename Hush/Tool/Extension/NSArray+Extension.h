//
//  NSArray+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSArray (Extension)

+ (NSMutableArray *)arrayWithJsonFile:(NSString *)filePath elementClass:(Class)cls;

@end

NS_ASSUME_NONNULL_END
