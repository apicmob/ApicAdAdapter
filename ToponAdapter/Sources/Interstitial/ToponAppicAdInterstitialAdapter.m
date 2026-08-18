//
//  ToponAppicAdInterstitialAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdInterstitialAdapter.h"
#import "ToponAppicAdInterstitialDelegate.h"

@interface ToponAppicAdInterstitialAdapter ()

@property (nonatomic, strong) ToponAppicAdInterstitialDelegate * interstitialDelegate;

@property (nonatomic, strong) APAdInterstitial *interstitialAd;

@end

@implementation ToponAppicAdInterstitialAdapter

#pragma mark - Ad load
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    dispatch_async(dispatch_get_main_queue(), ^{
        self.interstitialAd = [[APAdInterstitial alloc] initWithSlot:argument.serverContentDic[@"slot_id"] andDelegate:self.interstitialDelegate];
        [self.interstitialAd load];
    });
}
 
#pragma mark - Ad show
- (void)showInterstitialInViewController:(UIViewController *)viewController {
    [self.interstitialAd presentWithViewController:viewController];
}
 
#pragma mark - Ad ready
- (BOOL)adReadyInterstitialWithInfo:(NSDictionary *)info {
    return self.interstitialAd.ap_isReady;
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
    [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdInterstitialAdapter sendWin"] type:ATLogTypeExternal];
    
//    NSMutableDictionary *infoDic = [DemoCustomBaseAdapter getWinInfoResult:result];
//    [self.interstitialAd sendWinNotificationWithInfo:infoDic];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
   [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdInterstitialAdapter sendLoss"] type:ATLogTypeExternal];
    
//    NSString *priceStr = [self.interstitialAd mediaExt][@"ecpm"];
//    
//    NSMutableDictionary *infoDict = [DemoCustomBaseAdapter getLossInfoResult:result];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.interstitialAd sendLossNotificationWithInfo:infoDict];
}

#pragma mark - lazy
- (ToponAppicAdInterstitialDelegate *)interstitialDelegate{
    if (_interstitialDelegate == nil) {
        _interstitialDelegate = [[ToponAppicAdInterstitialDelegate alloc] init];
        _interstitialDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _interstitialDelegate;
}

@end
