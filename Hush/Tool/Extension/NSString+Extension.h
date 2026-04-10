//
//  NSString+Extension.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>
#import "PrefixHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface NSString (Extension)

/// 只有多个空格也算empty
@property(nonatomic, readonly) BOOL isEmpty;
/// 去除了无效字符（空格等）的字符串
@property(nonatomic, readonly) NSString *trimedString;

@property(nonatomic, readonly) NSString *randomElement;

- (instancetype)appendOrInsertToFront:(NSString *)string;

#pragma mark - 到时候要删掉的

- (NSString *)emoji;

- (CGSize)sizeWithMaxWidth:(CGFloat)width andFont:(UIFont *)font;

- (NSString *)originName;

+ (NSString *)currentName;

- (NSString *)firstStringSeparatedByString:(NSString *)separeted;

/** 测量文本的尺寸 */
- (CGSize) sizeWithFont:(UIFont *)font maxSize:(CGSize) maxSize;

@end

NS_ASSUME_NONNULL_END
