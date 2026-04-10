//
//  NetworkManager.m
//  Hush
//
//  Created by 蒙俊竹 on 2026/3/16.
//

#if ENABLE_MAIN

#import "PrefixHeader.h"
#import "UserInfo.h"
#import "AdManager.h"
#import "AdModel.h"
#import <UIKit/UIKit.h>
#import "NetworkManager.h"

@implementation NetworkManager

NSString * __attribute__((weak)) ABBridge_GetAppBaseURL(void)
{
    return @"";
}

+ (instancetype)sharedManager {
    static NetworkManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[self alloc] init];
        sharedInstance.baseURL = ABBridge_GetAppBaseURL();   // 服务器
        [sharedInstance afaceInit];
    });
    return sharedInstance;
}

- (void)afaceInit {
    [self afaceInitWithDeviceUUID:UserInfo.deviceUUID bundleId:UserInfo.bundleId systemVersion:UserInfo.systemVersion callback:^(id _Nullable json, NSError * _Nullable error) {
        if (error) {
            [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
            return;
        }
        if (!json || json == [NSNull null] || ![json isKindOfClass:[NSDictionary class]]) {
            [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
            return;
        }
        NSNumber *code = json[@"code"];
        NSString *message = json[@"message"];
        if (code && [code integerValue] == 200 && [message isEqualToString:@"success"]) {
            id data = [self safeValueForKey:@"data" fromDictionary:json];
            if ([data isKindOfClass:[NSDictionary class]]) {
                
#if ENABLE_ADS
                id adsData = [self safeValueForKey:@"ads" fromDictionary:data];
                if (adsData && [adsData isKindOfClass:[NSDictionary class]]) {
                    AdManager.sharedManager.adModel = [AdModel modelWithJSON:adsData];
                    NSLog(@"adModel initialized successful");
                    NSLog(@"广告参数接收完成！");
                    [AdManager.sharedManager handleAdsDataFeedback];
                    return;
                }
#endif
            }
        }
        [[NSNotificationCenter defaultCenter] postNotificationName:@"SplashAdDidFinish" object:nil];
    }];
}


#pragma mark - Interface

- (void)afaceInitWithDeviceUUID:(NSString *)deviceUUID bundleId:(NSString *)bundleId systemVersion:(NSString *)systemVersion callback:(WBNetworkBaseCallback)callback {
    NSDictionary *params = @{
        @"deviceUuid"    : deviceUUID ?: @"",
        @"bundleId"      : bundleId ?: @"",
        @"systemVersion" : systemVersion ?: @"",
    };
    [self POST:@"aface/init" params:params callback:callback];
}

- (void)getRecentFeedbacksWithCount:(NSInteger)count from:(NSInteger)fromId callback:(WBNetworkBaseCallback)callback {
    NSDictionary *params = @{
        @"deviceUuid" : UserInfo.deviceUUID,
        @"size" : @(count),
        @"from" : @(fromId)
    };
    [self POST:@"aface/recents" params:params callback:callback];
}

- (void)pullFeedbacksWithCount:(NSInteger)count callback:(WBNetworkBaseCallback)callback {
    NSDictionary *params = @{
        @"deviceUuid" : UserInfo.deviceUUID,
        @"size"       : @(count)
    };
    [self POST:@"aface/pull" params:params callback:callback];
}

- (void)sendMessageToFeedback:(NSString *)content imageURL:(NSURL * _Nullable)imageURL callback:(WBNetworkBaseCallback)callback {
    NSMutableDictionary *params = [@{
        @"deviceUuid" : UserInfo.deviceUUID ?: @"",
        @"content"    : content ?: @""
    } mutableCopy];
    if (imageURL) {
        [self uploadFeedbackWithParams:params imageURL:imageURL callback:callback];
        return;
    }
    params[@"image"] = @"";
    [self POST:@"aface/send" params:params callback:callback];
}


#pragma mark - Request

- (void)POST:(NSString *)path params:(NSDictionary *)params callback:(WBNetworkBaseCallback)callback {
    [self requestWithMethod:@"POST" path:path params:params callback:callback];
}

- (void)GET:(NSString *)path params:(NSDictionary *)params callback:(WBNetworkBaseCallback)callback {
    [self requestWithMethod:@"GET" path:path params:params callback:callback];
}

// 辅助方法：构建带有查询参数的 URL
- (NSURL *)buildURLWithPath:(NSString *)path params:(NSDictionary *)params {
    // 构建基础 URL
    NSString *baseUrlString = [self.baseURL stringByAppendingString:path];
    NSURL *baseURL = [NSURL URLWithString:baseUrlString];

    // 如果没有参数，直接返回基础 URL
    if (!params || params.count == 0) {
        return baseURL;
    }

    // 将参数转换为查询字符串
    NSMutableArray *queryItems = [NSMutableArray array];
    for (NSString *key in params.allKeys) {
        id rawValue = params[key];
        NSString *valueString = [self stringFromParamValue:rawValue];
        NSString *encodedKey = [key stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
        NSString *encodedValue = [valueString stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
        if (encodedKey && encodedValue) {
            [queryItems addObject:[NSString stringWithFormat:@"%@=%@", encodedKey, encodedValue]];
        }
    }

    // 将查询字符串附加到 URL
    NSString *queryString = [queryItems componentsJoinedByString:@"&"];
    NSString *finalURLString = [NSString stringWithFormat:@"%@?%@", baseUrlString, queryString];

    return [NSURL URLWithString:finalURLString];
}

- (NSString *)encodedQueryStringFromParams:(NSDictionary *)params {
    NSMutableArray *queryItems = [NSMutableArray array];
    for (NSString *key in params.allKeys) {
        id rawValue = params[key];
        NSString *valueString = [self stringFromParamValue:rawValue];
        NSString *encodedKey = [key stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
        NSString *encodedValue = [valueString stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]];
        if (encodedKey && encodedValue) {
            [queryItems addObject:[NSString stringWithFormat:@"%@=%@", encodedKey, encodedValue]];
        }
    }
    return [queryItems componentsJoinedByString:@"&"];
}

- (NSString *)stringFromParamValue:(id)value {
    if (!value || value == [NSNull null]) {
        return @"";
    }
    if ([value isKindOfClass:NSString.class]) {
        return (NSString *)value;
    }
    if ([value isKindOfClass:NSNumber.class]) {
        return [(NSNumber *)value stringValue];
    }
    if ([value isKindOfClass:NSArray.class] || [value isKindOfClass:NSDictionary.class]) {
        NSError *error = nil;
        NSData *data = [NSJSONSerialization dataWithJSONObject:value options:0 error:&error];
        if (data && !error) {
            return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
        }
    }
    return [value description];
}

- (id)safeValueForKey:(NSString *)key fromDictionary:(NSDictionary *)dict {
    id value = [dict objectForKey:key];
    if (value == [NSNull null] || value == nil) {
        return nil;
    }
    return value;
}

- (void)requestWithMethod:(NSString *)method path:(NSString *)path params:(NSDictionary *)params callback:(WBNetworkBaseCallback)callback {
    NSURL *url;
    if ([method isEqualToString:@"GET"]) {
        url = [self buildURLWithPath:path params:params];
    } else {
        url = [NSURL URLWithString:[self.baseURL stringByAppendingString:path]];
    }
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    [request setHTTPMethod:method];
    if (![method isEqualToString:@"GET"] && params && params.count > 0) {
        NSString *postString = [self encodedQueryStringFromParams:params];
        [request setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
        [request setHTTPBody:[postString dataUsingEncoding:NSUTF8StringEncoding]];
    }
    [self performRequest:request callback:callback];
}

- (void)performRequest:(NSMutableURLRequest *)request callback:(WBNetworkBaseCallback)callback {
    NSURLSessionDataTask *dataTask = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
        if (error) {
            NSLog(@"Error fetching data: %@", error.localizedDescription);
            if (callback) {
                callback(nil, error);
            }
            return;
        }
        NSError *jsonError;
        id jsonResponse = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError] : nil;
        if (jsonError) {
            NSLog(@"Error parsing JSON: %@", jsonError.localizedDescription);
            if (callback) {
                callback(nil, jsonError);
            }
            return;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            if (callback) {
                if (jsonResponse == [NSNull null]) {
                    callback(nil, nil);
                } else {
                    callback(jsonResponse, nil);
                }
            }
        });
    }];
    [dataTask resume];
}

- (void)uploadFeedbackWithParams:(NSDictionary *)params imageURL:(NSURL *)imageURL callback:(WBNetworkBaseCallback)callback {
    NSData *imageData = nil;
    NSString *fileName = @"upload.jpg";
    NSString *mimeType = @"image/jpeg";

    if (imageURL.isFileURL) {
        imageData = [NSData dataWithContentsOfURL:imageURL];
        if (imageURL.lastPathComponent.length > 0) {
            fileName = imageURL.lastPathComponent;
        }
        NSString *ext = imageURL.pathExtension.lowercaseString;
        if ([ext isEqualToString:@"png"]) {
            mimeType = @"image/png";
        } else if ([ext isEqualToString:@"heic"] || [ext isEqualToString:@"heif"]) {
            mimeType = @"image/heic";
        }
    }

    if (!imageData || imageData.length == 0) {
        NSError *error = [NSError errorWithDomain:@"NetworkManager" code:-3 userInfo:@{NSLocalizedDescriptionKey: @"Failed to read image file"}];
        if (callback) { callback(nil, error); }
        return;
    }

    if ([mimeType isEqualToString:@"image/heic"] || [mimeType isEqualToString:@"image/heif"]) {
        UIImage *img = [UIImage imageWithData:imageData];
        NSData *jpegData = img ? UIImageJPEGRepresentation(img, 0.9) : nil;
        if (jpegData && jpegData.length > 0) {
            imageData = jpegData;
            mimeType = @"image/jpeg";
            NSString *base = [fileName stringByDeletingPathExtension];
            fileName = (base.length > 0) ? [base stringByAppendingPathExtension:@"jpg"] : @"upload.jpg";
        }
    }

    const NSUInteger maxBytes = 600 * 1024;
    if (imageData.length > maxBytes) {
        UIImage *img = [UIImage imageWithData:imageData];
        if (img) {
            if ([mimeType isEqualToString:@"image/jpeg"]) {
                CGFloat q = 0.8;
                NSData *data = UIImageJPEGRepresentation(img, q);
                while (data && data.length > maxBytes && q > 0.3) {
                    q -= 0.15;
                    data = UIImageJPEGRepresentation(img, q);
                }
                if (data && data.length > maxBytes) {
                    CGSize size = img.size;
                    CGFloat longSide = MAX(size.width, size.height);
                    CGFloat maxDim = 1280.0;
                    if (longSide > maxDim) {
                        CGFloat scale = maxDim / longSide;
                        CGSize newSize = CGSizeMake(floor(size.width * scale), floor(size.height * scale));
                        UIGraphicsBeginImageContextWithOptions(newSize, YES, 1.0);
                        [img drawInRect:CGRectMake(0, 0, newSize.width, newSize.height)];
                        UIImage *scaled = UIGraphicsGetImageFromCurrentImageContext();
                        UIGraphicsEndImageContext();
                        img = scaled ?: img;
                        data = UIImageJPEGRepresentation(img, MIN(q, 0.75));
                    }
                }
                if (data && data.length > 0) {
                    imageData = data;
                }
            } else if ([mimeType isEqualToString:@"image/png"]) {
                CGSize size = img.size;
                CGFloat longSide = MAX(size.width, size.height);
                CGFloat maxDim = 1280.0;
                if (longSide > maxDim) {
                    CGFloat scale = maxDim / longSide;
                    CGSize newSize = CGSizeMake(floor(size.width * scale), floor(size.height * scale));
                    UIGraphicsBeginImageContextWithOptions(newSize, NO, 1.0);
                    [img drawInRect:CGRectMake(0, 0, newSize.width, newSize.height)];
                    UIImage *scaled = UIGraphicsGetImageFromCurrentImageContext();
                    UIGraphicsEndImageContext();
                    img = scaled ?: img;
                }
                NSData *pngData = UIImagePNGRepresentation(img);
                if (pngData && pngData.length <= maxBytes) {
                    imageData = pngData;
                } else {
                    CGFloat q = 0.8;
                    NSData *jpegData = UIImageJPEGRepresentation(img, q);
                    while (jpegData && jpegData.length > maxBytes && q > 0.3) {
                        q -= 0.15;
                        jpegData = UIImageJPEGRepresentation(img, q);
                    }
                    if (jpegData && jpegData.length > 0) {
                        imageData = jpegData;
                        mimeType = @"image/jpeg";
                        NSString *base = [fileName stringByDeletingPathExtension];
                        fileName = (base.length > 0) ? [base stringByAppendingPathExtension:@"jpg"] : @"upload.jpg";
                    }
                }
            } else {
                CGFloat q = 0.8;
                NSData *jpegData = UIImageJPEGRepresentation(img, q);
                while (jpegData && jpegData.length > maxBytes && q > 0.3) {
                    q -= 0.15;
                    jpegData = UIImageJPEGRepresentation(img, q);
                }
                if (jpegData && jpegData.length > 0) {
                    imageData = jpegData;
                    mimeType = @"image/jpeg";
                    NSString *base = [fileName stringByDeletingPathExtension];
                    fileName = (base.length > 0) ? [base stringByAppendingPathExtension:@"jpg"] : @"upload.jpg";
                }
            }
        }
    }

    NSString *boundary = [NSString stringWithFormat:@"Boundary-%@", NSUUID.UUID.UUIDString];
    NSMutableData *body = [NSMutableData data];
    [params enumerateKeysAndObjectsUsingBlock:^(id key, id obj, BOOL *stop) {
        NSString *value = [self stringFromParamValue:obj];
        [body appendData:[[NSString stringWithFormat:@"--%@\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];
        [body appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"%@\"\r\n\r\n", key] dataUsingEncoding:NSUTF8StringEncoding]];
        [body appendData:[[NSString stringWithFormat:@"%@\r\n", value] dataUsingEncoding:NSUTF8StringEncoding]];
    }];

    [body appendData:[[NSString stringWithFormat:@"--%@\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"image\"; filename=\"%@\"\r\n", fileName] dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[[NSString stringWithFormat:@"Content-Type: %@\r\n\r\n", mimeType] dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:imageData];
    [body appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[[NSString stringWithFormat:@"--%@--\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];

    NSURL *url = [NSURL URLWithString:[self.baseURL stringByAppendingString:@"aface/send"]];
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"POST";
    [request setValue:[NSString stringWithFormat:@"multipart/form-data; boundary=%@", boundary] forHTTPHeaderField:@"Content-Type"];
    request.HTTPBody = body;
    [self performRequest:request callback:callback];
}


@end


#endif
