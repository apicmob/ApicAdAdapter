//
//  ToponAppicBaseAdapter.h
//  iOSDemo
//
//  Created by gtq on 2026/4/8.
//

#import <AnyThinkSDK/AnyThinkSDK.h>
#import "ToponAppicAdapterCommonHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface ToponAppicBaseAdapter : ATBaseMediationAdapter

//C2S flow needed
+ (NSMutableDictionary *)getLossInfoResult:(ATBidWinLossResult *)winLossResult;

//C2S flow needed
+ (NSMutableDictionary *)getWinInfoResult:(ATBidWinLossResult *)winLossResult;

//C2S flow needed
+ (NSMutableDictionary *)getC2SInfo:(double)ecpm currency:(NSString *)currency;

@end

NS_ASSUME_NONNULL_END
