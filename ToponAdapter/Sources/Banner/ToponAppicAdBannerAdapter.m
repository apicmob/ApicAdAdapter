//
//  ToponAppicBannerAdapter.m
//  iOSDemo
//
//  Created by gtq on 2026/4/8.
//

#import "ToponAppicAdBannerAdapter.h"
#import "ToponAppicAdBannerDelegate.h"

@interface ToponAppicAdBannerAdapter ()

@property (nonatomic, strong) ToponAppicAdBannerDelegate * bannerDelegate;

@property (nonatomic, strong) APAdBannerView *bannerView;

@end

@implementation ToponAppicAdBannerAdapter

#pragma mark - Ad load
- (void)loadADWithArgument:(ATAdMediationArgument *)argument {
    dispatch_async(dispatch_get_main_queue(), ^{
 
        CGSize bannerSize = CGSizeMake(320, 50);
        APAdBannerSize apBannerSize = APAdBannerSize320x50;
        if (!CGSizeEqualToSize(argument.bannerSize, CGSizeZero)) {
            bannerSize = argument.bannerSize;
            if (bannerSize.width == 468) {
                apBannerSize = APAdBannerSize468x60;
            } else if (bannerSize.width == 728) {
                apBannerSize = APAdBannerSize728x90;
            }
        }
        
        self.bannerView = [[APAdBannerView alloc] initWithFrame:CGRectMake(0, 0, bannerSize.width, bannerSize.height) Slot:argument.serverContentDic[@"slot_id"] adSize:apBannerSize delegate:self.bannerDelegate rootViewController:argument.viewController];
        [self.bannerView setInterval:-1];
        [self.bannerView load];
    });
}

#pragma mark - lazy
- (ToponAppicAdBannerDelegate *)bannerDelegate{
    if (_bannerDelegate == nil) {
        _bannerDelegate = [[ToponAppicAdBannerDelegate alloc] init];
        _bannerDelegate.adStatusBridge = self.adStatusBridge;
    }
    return _bannerDelegate;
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
    [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdBannerAdapter sendWin"] type:ATLogTypeExternal];
    
//    NSMutableDictionary *infoDic = [ToponAppicBaseAdapter getWinInfoResult:result];
//    [self.bannerView sendWinNotificationWithInfo:infoDic];
}

- (void)sendLoss:(ATBidWinLossResult *)result {
   [ATAdLogger logMessage:[NSString stringWithFormat:@"ToponAppicAdBannerAdapter sendLoss"] type:ATLogTypeExternal];
    
//    NSString *priceStr = [NSString stringWithFormat:@"%f", [self.bannerView ap_ecpm]];
//    
//    NSMutableDictionary *infoDict = [ToponAppicBaseAdapter getLossInfoResult:result];
//    [infoDict AT_setDictValue:priceStr key:kMSAdMediaWinPrice];
//    [self.bannerView sendLossNotificationWithInfo:infoDict];
}

@end
