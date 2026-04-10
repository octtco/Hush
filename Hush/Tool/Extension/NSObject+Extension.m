//
//  NSObject+Extension.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "NSObject+Extension.h"
#import "NSObject+YYModel.h"

@implementation NSObject (Extension)

+ (instancetype) modelWithJsonFile:(NSString *)filePath {
    NSData *data = [NSData dataWithContentsOfFile:filePath];
    if (data == nil) {
        return nil;
    }
    
    id json = [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingFragmentsAllowed error:nil];
    
    if ([self.class isEqual:NSArray.class] || [self.class isEqual:NSDictionary.class]) {
        if ([json isKindOfClass:self.class]) {
            return json;
        } else {
            return nil;
        }
    }
    
    return [self modelWithJSON:json];
}

- (void) writeToJsonFile:(NSString *)filePath {
    NSData *data = [self modelToJSONData];
    [data writeToFile:filePath atomically:YES];
}

@end
