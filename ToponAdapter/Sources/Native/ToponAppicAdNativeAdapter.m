//
//  ToponAppicAdNativeAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdNativeAdapter.h"
#import "ToponAppicAdNativeDelegate.h"

@interface ToponAppicAdNativeAdapter ()

@property (nonatomic, strong) ToponAppicAdNativeDelegate * nativeDelegate;
@property (nonatomic, strong) APAdNative                 * nativeAd;

@end

@implementation ToponAppicAdNativeAdapter

#pragma mark - init
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
   
    dispatch_async(dispatch_get_main_queue(), ^{
        
        self.nativeAd = [[APAdNative alloc]initWithSlot:argument.serverContentDic[@"slot_id"] andDelegate:self.nativeDelegate];
        
        self.nativeDelegate.adMediationArgument = argument;
        
        [self.nativeAd load];
    });
}

#pragma mark - C2S Win Loss
- (void)didReceiveBidResult:(ATBidWinLossResult *)result {
    
    if (result.bidResultType == ATBidWinLossResultTypeWin) {
        [self sendWin:result];
        return;
    }
    
    [self sendLoss:result];
}

- (void)sendWin:(ATBidWinLossResult *)result {
    [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdNativeAdapter sendWin"] type:ATLogTypeExternal];
//    NSMutableDictionary *infoDict = [DemoCustomBaseAdapter getWinInfoResult:result];
//    
//    NSString *priceStr = [self.nativeExpressAd mediaExt][@"ecpm"];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.nativeExpressAd sendWinNotificationWithInfo:infoDict];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
    [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdNativeAdapter sendLoss"] type:ATLogTypeExternal];
//    NSMutableDictionary *infoDic = [DemoCustomBaseAdapter getLossInfoResult:result];
//    [self.nativeExpressAd sendLossNotificationWithInfo:infoDic];
}
 
#pragma mark - lazy
- (ToponAppicAdNativeDelegate *)nativeDelegate{
    if (_nativeDelegate == nil) {
        _nativeDelegate = [[ToponAppicAdNativeDelegate alloc] init];
        _nativeDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _nativeDelegate;
}


@end
