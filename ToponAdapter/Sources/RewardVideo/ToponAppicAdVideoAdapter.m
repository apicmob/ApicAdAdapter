//
//  ToponAppicAdVideoAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdVideoAdapter.h"
#import "ToponAppicAdVideoDelegate.h"

@interface ToponAppicAdVideoAdapter ()

@property(nonatomic, strong) ToponAppicAdVideoDelegate *rewardedVideoDelegate;
@property (nonatomic, strong) APAdRewardVideo *rewardAd;

@end

@implementation ToponAppicAdVideoAdapter

#pragma mark - Ad load
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    dispatch_async(dispatch_get_main_queue(), ^{
        self.rewardAd = [[APAdRewardVideo alloc] initWithSlot:argument.serverContentDic[@"slot_id"] andDelegate:self.rewardedVideoDelegate];
        self.rewardAd.ap_mute = [argument.localInfoDic[@"video_muted"] intValue] == 0 ? NO : YES;;
        [self.rewardAd load];
    });
}
 
#pragma mark - Ad show
- (void)showRewardedVideoInViewController:(UIViewController *)viewController {
    [self.rewardAd presentWithViewController:viewController];
}

#pragma mark - Ad ready
- (BOOL)adReadyRewardedWithInfo:(NSDictionary *)info {
    return self.rewardAd.ap_isReady;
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
    [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdVideoAdapter sendWin"] type:ATLogTypeExternal];
    
//    NSMutableDictionary *infoDic = [DemoCustomBaseAdapter getWinInfoResult:result];
//    [self.rewardAd sendWinNotificationWithInfo:infoDic];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
   [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdVideoAdapter sendLoss"] type:ATLogTypeExternal];
    
//    NSString *priceStr = [self.rewardAd mediaExt][@"ecpm"];
//    
//    NSMutableDictionary *infoDict = [DemoCustomBaseAdapter getLossInfoResult:result];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.rewardAd sendLossNotificationWithInfo:infoDict];
}

#pragma mark - lazy
- (ToponAppicAdVideoDelegate *)rewardedVideoDelegate{
    if (_rewardedVideoDelegate == nil) {
        _rewardedVideoDelegate = [[ToponAppicAdVideoDelegate alloc] init];
        _rewardedVideoDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _rewardedVideoDelegate;
}

@end
