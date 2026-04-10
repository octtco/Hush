//
//  SceneDelegate.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#import "SceneDelegate.h"
#import "MainViewController.h"


@interface SceneDelegate ()

@end

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    
    UIWindowScene *windowScene = (UIWindowScene*)scene;
    self.window = [[UIWindow alloc] initWithFrame: [[UIScreen mainScreen] bounds]];
    [self.window setWindowScene: windowScene];
    
    if (connectionOptions.shortcutItem) {
        self.stashedShortcutItem = connectionOptions.shortcutItem;
    }
    
    MainViewController *viewController = [[MainViewController alloc] init]; // need import ViewController.h head file
    [self.window setRootViewController: viewController];    // set root view controller
    [self.window makeKeyAndVisible];    // show it
     
}


- (void)sceneDidDisconnect:(UIScene *)scene {
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
}


- (void)sceneWillResignActive:(UIScene *)scene {
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
}


@end

