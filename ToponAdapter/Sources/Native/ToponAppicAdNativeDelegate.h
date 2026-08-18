//
//  ToponAppicAdNativeDelegate.h
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import <Foundation/Foundation.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicAdNativeDelegate : NSObject<APAdNativeDelegate>

@property (nonatomic,strong) ATNativeAdStatusBridge *adStatusBridge;

@property (nonatomic, strong) ATAdMediationArgument *adMediationArgument;

@end

NS_ASSUME_NONNULL_END
