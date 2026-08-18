//
//  TPApicMobBaseManager.m
//  TradPlusDemo
//
//  Created by gtq on 2025/11/24.
//  Copyright © 2025 tradplus. All rights reserved.
//

#import "TPApicMobBaseManager.h"
#import <APSDK/APSDK.h>

void AP_tp_dispatch_main_queue(void(^block)(void))
{
    if (block) {
        if ([NSThread isMainThread]) {
            block();
        }else{
            dispatch_async(dispatch_get_main_queue(), ^{
                block();
            });
        }
    }
}

@interface TPApicMobBaseManager ()

@property (atomic, assign) BOOL isInitSucceed;

@end

@implementation TPApicMobBaseManager

+ (instancetype)sharedManager {
    static TPApicMobBaseManager *sharedManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedManager = [[TPApicMobBaseManager alloc] init];
    });
    return sharedManager;
}

+ (void)initSdk:(NSString *)appId
{
    if ([TPApicMobBaseManager sharedManager].isInitSucceed) {
        return;
    }
    [TPApicMobBaseManager sharedManager].isInitSucceed = YES;
    NSLog(@"apicmob appid = %@", appId);
    AP_tp_dispatch_main_queue(^{
        [self initAPSDK:appId];
    });

}

+ (void)initAPSDK:(NSString *)appid {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        [[APSDK sharedInstance] initWithAppId:appid];
    });
}

+ (NSString *)sdkVersion
{
    return [[APSDK sharedInstance] sdkVersion];
}
@end
