//
//  UIResponder+GXRouter.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "UIResponder+GXRouter.h"

@implementation UIResponder (GXRouter)

- (void)routerEventWithName:(NSString *)eventName userInfo:(NSDictionary *)userInfo
{
    [[self nextResponder] routerEventWithName:eventName userInfo:userInfo];
}

@end
