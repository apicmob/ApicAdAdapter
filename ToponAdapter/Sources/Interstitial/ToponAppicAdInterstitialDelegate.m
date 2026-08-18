//
//  ToponAppicInterstitialDelegate.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdInterstitialDelegate.h"

@implementation ToponAppicAdInterstitialDelegate

- (void) apAdInterstitialDidLoadSuccess:(nonnull APAdInterstitial *) ad
{
    NSLog(@"%s", __FUNCTION__);
    NSDictionary * extraDic = [ToponAppicBaseAdapter getC2SInfo:ad.ap_ecpm currency:ad.ap_currency];
    //传入自定义参数
    [self.adStatusBridge setNetworkCustomInfo:extraDic];
     
    [self.adStatusBridge atOnInterstitialAdLoadedExtra:extraDic];
//    [self trackInterstitialAdRenderSuccess:ad adExtra:nil];
//    [self trackInterstitialAdDataLoadSuccess:ad adExtra:nil];
}

/**
 * Interstitial ad slot failed to load.
 * @param ad : the ad for interstitial
 * @param err : the reason of error
 */
- (void) apAdInterstitialDidLoadFail:(nonnull APAdInterstitial *) ad
                           withError:(nonnull NSError *) err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [self.adStatusBridge atOnAdLoadFailed:err adExtra:nil];
}

/**
 * Interstitial ad slot presented successfully.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialDidPresentSuccess:(nonnull APAdInterstitial *) ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdShow:nil];
}

/**
 * Interstitial ad slot failed to present.
 * @param ad : the ad for interstitial
 * @param err : the reason of error
 */
- (void) apAdInterstitialDidPresentFail:(nonnull APAdInterstitial *)ad withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [self.adStatusBridge atOnAdShowFailed:err extra:nil];
}

/**
 * Interstitial ad is clicked.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialDidClick:(nonnull APAdInterstitial *) ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdClick:nil];
}

/**
 * Interstitial ad landing is presented.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialDidPresentLanding:(nonnull APAdInterstitial *)ad
{
    
}

/**
 * Interstitial ad landing is dismissed.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialDidDismissLanding:(nonnull APAdInterstitial *)ad
{
    
}

/**
 * After ad is clicked, interstitial ad application will enter background.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialApplicationWillEnterBackground:(nonnull APAdInterstitial *)ad
{
    
}

/**
 * Interstitial ad is dismissed.
 * @param ad : the ad for interstitial
 */
- (void) apAdInterstitialDidDismiss:(nonnull APAdInterstitial *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdClosed:nil];
}

@end
