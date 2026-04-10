//
//  KeyGenerator.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "KeyGenerator.h"
#import "PrefixHeader.h"

#define UPPERCASE @"ABCDEFGHIJKLMNOPQRSTUVWXYZ"
#define LOWERCASE @"abcdefghijklmnopqrstuvwxyz"
#define NUMBER @"1234567890"
#define SYMBOL @"!?&|%$"

@implementation KeyGenerator

+ (NSString *)keyWithLength:(NSUInteger)length hasUppercase:(BOOL)hasUppercase hasLowercase:(BOOL)hasLowercase hasNumber:(BOOL)hasNumber hasSymbol:(BOOL)hasSymbol {
    
    BOOL arrayMask[4] = {hasUppercase, hasLowercase, hasNumber, hasSymbol};
    NSArray *arrayAll = @[UPPERCASE, LOWERCASE, NUMBER, SYMBOL];
    
    NSMutableArray<NSString *> *arrayCandidates = [NSMutableArray arrayWithCapacity:4];
    for (int i = 0; i < 4; i++) {
        if (arrayMask[i]) {
            [arrayCandidates addObject:arrayAll[i]];
        }
    }
    
    NSMutableString *stringCandidates = [NSMutableString string];
    for (NSString *candidate in arrayCandidates) {
        [stringCandidates appendString:candidate];
    }
    
    NSMutableString *result = [NSMutableString string];
    
    for (int i = 0; i < length; i++) {
        [result appendOrInsertToFront:(i < arrayCandidates.count ? arrayCandidates[i] : stringCandidates).randomElement];
    }
    
    return result.copy;
}

@end
