//
//  ToponAppicAdSplashDelegate.h
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import <Foundation/Foundation.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicAdSplashDelegate : NSObject<APAdSplashDelegate>

@property (nonatomic, strong) ATSplashAdStatusBridge * adStatusBridge;
@property (nonatomic, assign) BOOL isReady;

@end

NS_ASSUME_NONNULL_END
