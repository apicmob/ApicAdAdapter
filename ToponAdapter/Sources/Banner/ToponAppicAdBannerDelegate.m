//
//  ToponAppicAdBannerDelegate.m
//  iOSDemo
//
//  Created by gtq on 2026/4/8.
//

#import "ToponAppicAdBannerDelegate.h"

@implementation ToponAppicAdBannerDelegate

- (void) apAdBannerViewDidLoadSuccess:(nonnull APAdBannerView *)ad
{
    NSLog(@"%s", __FUNCTION__);
    NSDictionary * extraDic = [ToponAppicBaseAdapter getC2SInfo:[ad ap_ecpm] currency:ad.ap_currency];
    //自定义参数
//    [extraDic setValue:@"custom params value" forKey:@"custom params key"];
    [self.adStatusBridge atOnBannerAdLoadedWithView:ad adExtra:extraDic];
}

- (void) apAdBannerViewDidLoadFail:(nonnull APAdBannerView *)ad
                         withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [self.adStatusBridge atOnAdLoadFailed:err adExtra:nil];
}

- (void) apAdBannerViewDidPresentSuccess:(nonnull APAdBannerView *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdShow:nil];
}

- (void) apAdBannerViewDidClick:(nonnull APAdBannerView *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdClick:nil];
}

@end
