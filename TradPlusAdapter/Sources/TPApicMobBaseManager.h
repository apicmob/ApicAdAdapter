//
//  TPApicMobBaseManager.h
//  TradPlusDemo
//
//  Created by gtq on 2025/11/24.
//  Copyright © 2025 tradplus. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <TradPlusAds/TradPlusAdWaterfallItem.h>
#import <APSDK/APPch.h>

NS_ASSUME_NONNULL_BEGIN

void AP_tp_dispatch_main_queue(void(^block)(void));

@interface TPApicMobBaseManager : NSObject

+ (instancetype)sharedManager;
+ (void)initSdk:(NSString *)appId;
+ (NSString *)sdkVersion;

@end

NS_ASSUME_NONNULL_END
