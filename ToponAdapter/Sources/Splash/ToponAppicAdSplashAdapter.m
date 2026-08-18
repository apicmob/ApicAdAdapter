//
//  ToponAppicAdSplashAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdSplashAdapter.h"
#import "ToponAppicAdSplashDelegate.h"

@interface ToponAppicAdSplashAdapter ()

@property (nonatomic, strong) APAdSplash *splashAd;

@property (nonatomic, strong) ToponAppicAdSplashDelegate *splashDelegate;

@end

@implementation ToponAppicAdSplashAdapter

#pragma mark - load Ad
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
     
    dispatch_async(dispatch_get_main_queue(), ^{
        
        self.splashAd = [[APAdSplash alloc] initWithSlot:argument.serverContentDic[@"slot_id"] andDelegate:self.splashDelegate];
        
        //Get the bottom logo view
        UIView *containerView = argument.localInfoDic[kATSplashExtraContainerViewKey];
        if (containerView) {
            [self.splashAd setSplashBottomView:containerView autoFitForDisplay:YES];
        }
        
        [self.splashAd load];
    });
}
 
// Ad ready
- (BOOL)adReadySplashWithInfo:(NSDictionary *)info {
    return self.splashDelegate.isReady;
}

// Ad show
- (void)showSplashAdInWindow:(UIWindow *)window inViewController:(UIViewController *)inViewController parameter:(NSDictionary *)parameter {
    [self.splashAd presentWithViewController:inViewController];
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
    [ATAdLogger logMessage:[NSString stringWithFormat:@"DemoCustomSplashAdapter sendWin"] type:ATLogTypeExternal];
    
//    NSMutableDictionary *infoDic = [DemoCustomBaseAdapter getWinInfoResult:result];
//    [self.splashAd sendWinNotificationWithInfo:infoDic];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
   [ATAdLogger logMessage:[NSString stringWithFormat:@"DemoCustomSplashAdapter sendLoss"] type:ATLogTypeExternal];
    
//    NSString *priceStr = [self.splashAd mediaExt][@"ecpm"];
//    
//    NSMutableDictionary *infoDict = [DemoCustomBaseAdapter getLossInfoResult:result];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.splashAd sendLossNotificationWithInfo:infoDict];
}

#pragma mark - lazy
- (ToponAppicAdSplashDelegate *)splashDelegate {
    if (_splashDelegate == nil) {
        _splashDelegate = [[ToponAppicAdSplashDelegate alloc] init];
        _splashDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _splashDelegate;
}

@end
