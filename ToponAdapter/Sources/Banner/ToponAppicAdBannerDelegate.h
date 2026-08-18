//
//  ToponAppicAdBannerDelegate.h
//  iOSDemo
//
//  Created by gtq on 2026/4/8.
//

#import <Foundation/Foundation.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicAdBannerDelegate : NSObject<APAdBannerViewDelegate>

@property (nonatomic, strong) ATBannerAdStatusBridge * adStatusBridge;

@end

NS_ASSUME_NONNULL_END
