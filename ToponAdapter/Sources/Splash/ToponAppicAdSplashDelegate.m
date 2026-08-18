//
//  ToponAppicAdSplashDelegate.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdSplashDelegate.h"
#import "ToponAppicAdSplashAdapter.h"

@implementation ToponAppicAdSplashDelegate

- (void) apAdSplashDidLoadSuccess:(nonnull APAdSplash *)ad
{
    NSLog(@"%s", __FUNCTION__);
    self.isReady = YES;
    NSDictionary * dic = [ToponAppicBaseAdapter getC2SInfo:ad.ap_ecpm currency:ad.ap_currency];
    [self.adStatusBridge atOnSplashAdLoadedExtra:dic];
}

/**
 * Splash ad slot failed to load.
 * @param ad : the ad for splash
 * @param err : the reason of error
 */
- (void) apAdSplashDidLoadFail:(nonnull APAdSplash *)ad withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [self.adStatusBridge atOnAdLoadFailed:err adExtra:nil];
}

/**
 * Splash ad slot presented successfully.
 * @param ad : the ad for splash
 */
- (void) apAdSplashDidPresentSuccess:(nonnull APAdSplash *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdShow:nil];
}

/**
 * Splash ad slot failed to present.
 * @param ad : the ad for splash
 * @param err : the reason of error
 */
- (void) apAdSplashDidPresentFail:(nonnull APAdSplash *)ad withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [self.adStatusBridge atOnAdShowFailed:err extra:nil];
}

/**
 * Splash ad is clicked.
 * @param ad : the ad for splash
 */
- (void) apAdSplashDidClick:(nonnull APAdSplash *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdClick:nil];
}

/**
 * Splash ad landing is presented.
 * @param ad : the ad for splash
 */
- (void) apAdSplashDidPresentLanding:(nonnull APAdSplash *)ad
{
    
}

/**
 * Splash ad landing is dismissed.
 * @param ad : the ad for splash
 */
- (void) apAdSplashDidDismissLanding:(nonnull APAdSplash *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdDetailClosed:nil];
}

/**
 * After ad is clicked, splash ad application will enter background.
 * @param ad : the ad for splash
 */
- (void) apAdSplashApplicationWillEnterBackground:(nonnull APAdSplash *)ad
{
    
}

/**
 * Splash ad is dismissed.
 * @param ad : the ad for splash
 */
- (void) apAdSplashDidDismiss:(nonnull APAdSplash *)ad
{
    NSLog(@"%s", __FUNCTION__);
    [self.adStatusBridge atOnAdClosed:nil];
}

/**
 * Splash ad periodically reports time left for splash impression.
 * @param time : the time for splash to present,  unit ms.
 */
- (void) apAdSplashDidPresentTimeLeft:(NSUInteger)time
{
    
}

@end
