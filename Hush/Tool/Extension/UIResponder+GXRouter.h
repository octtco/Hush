//
//  UIResponder+GXRouter.h
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import <UIKit/UIKit.h>

@interface UIResponder (GXRouter)

// router message and the responder who you want will respond this method
- (void)routerEventWithName:(NSString *)eventName userInfo:(NSDictionary *)userInfo;

@end
