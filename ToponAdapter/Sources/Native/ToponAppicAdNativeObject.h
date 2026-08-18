//
//  ToponAppicAdNativeObject.h
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import <AnyThinkSDK/AnyThinkSDK.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicAdNativeObject : ATCustomNetworkNativeAd

@property (nonatomic, strong, nullable) APAdNative * adNative;

@end

NS_ASSUME_NONNULL_END
