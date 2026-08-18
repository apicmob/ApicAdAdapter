//
//  ToponAppicAdInterstitialDelegate.h
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import <Foundation/Foundation.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicAdInterstitialDelegate : NSObject<APAdInterstitialDelegate>

@property (nonatomic, strong) ATInterstitialAdStatusBridge * adStatusBridge;

@end

NS_ASSUME_NONNULL_END
