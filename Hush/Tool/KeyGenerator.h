//
//  KeyGenerator.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface KeyGenerator : NSObject

+ (NSString *)keyWithLength:(NSUInteger)length hasUppercase:(BOOL)hasUppercase hasLowercase:(BOOL)hasLowercase hasNumber:(BOOL)hasNumber hasSymbol:(BOOL)hasSymbol;

@end

NS_ASSUME_NONNULL_END
