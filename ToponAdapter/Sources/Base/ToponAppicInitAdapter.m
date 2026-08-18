//
//  ToponAppicInitAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/8.
//

#import "ToponAppicInitAdapter.h"

@interface ToponAppicInitAdapter ()<APSDKDelegate>

@end

@implementation ToponAppicInitAdapter

/// - Parameter adInitArgument: server info
- (void)initWithInitArgument:(ATAdInitArgument *)adInitArgument {
    dispatch_async(dispatch_get_main_queue(), ^{
        //Get dashboard setting params in serverContentDic
        [[APSDK sharedInstance] initWithAppId:adInitArgument.serverContentDic[@"app_id"] andDelegate:self];
    });
}

#pragma mark - version
- (nullable NSString *)sdkVersion {
    return [[APSDK sharedInstance] sdkVersion];
}

- (nullable NSString *)adapterVersion {
    return @"2.6.4.0";
}

#pragma mark APSDKDelegate
- (void) sdkDidInitialize
{
    [self notificationNetworkInitSuccess];
}

- (void) sdkFailedToInitializeWithError:(nonnull NSError *)error
{
    [self notificationNetworkInitFail:error];
}

@end
