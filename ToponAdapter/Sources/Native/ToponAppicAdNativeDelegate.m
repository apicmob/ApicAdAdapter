//
//  ToponAppicAdNativeDelegate.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdNativeDelegate.h"
#import "ToponAppicAdNativeObject.h"

@interface ToponAppicAdNativeDelegate ()

@property (nonatomic, strong) APAdNative * adNative;

@end

@implementation ToponAppicAdNativeDelegate


- (void) apAdNativeDidLoadSuccess:(nonnull APAdNative *)ad
{
//    self trackNativeAdLoaded:<#(nonnull NSArray *)#>
    
    ToponAppicAdNativeObject *nativeObject = [[ToponAppicAdNativeObject alloc] init];
    nativeObject.adNative = ad;
    nativeObject.nativeAdRenderType = ATNativeAdRenderSelfRender;
    nativeObject.title = ad.ap_adTitle;
    nativeObject.mainText = ad.ap_adDescription;
    nativeObject.ctaText = ad.ap_adDescription;
//    nativeObject.rating = @([ad.metaAppScore doubleValue]);
//    nativeObject.appPrice = ad.metaAppPrice;
    
    CGSize imageSize = ad.ap_adScreenshot.size;
    nativeObject.mainImageWidth = imageSize.width;
    nativeObject.mainImageHeight = imageSize.height;

    nativeObject.icon = ad.ap_adIcon;
    nativeObject.iconUrl = ad.ap_adIconUrl;
    nativeObject.mainImage = ad.ap_adScreenshot;
    nativeObject.imageUrl = ad.ap_adScreenshotUrl;
    if (ad.ap_adScreenshotUrl) {
        nativeObject.imageList = @[ad.ap_adScreenshotUrl];
    }

    NSDictionary * infoDic = [ToponAppicBaseAdapter getC2SInfo:ad.ap_ecpm currency:ad.ap_currency];
    [self.adStatusBridge atOnNativeAdLoadedArray:@[nativeObject] adExtra:infoDic];
    
    NSLog(@"%s", __FUNCTION__);
}


/**
 * Native ad slot failed to load.
 * @param ad : the ad for native
 * @param err : the reason of error
 */
- (void) apAdNativeDidLoadFail:(nonnull APAdNative *)ad withError:(nonnull NSError *)err
{
    [self.adStatusBridge atOnAdLoadFailed:err adExtra:nil];
    NSLog(@"%s, error = %@", __FUNCTION__, err);
}

/**
 * Native ad slot presented successfully.
 * @param ad : the ad for native
 */
- (void) apAdNativeDidPresentSuccess:(nonnull APAdNative *) ad
{
    [self.adStatusBridge atOnAdShow:nil];
    NSLog(@"%s", __FUNCTION__);
}

/**
 * Native ad is clicked.
 * @param ad : the ad for native
 */
- (void) apAdNativeDidClick:(nonnull APAdNative *)ad
{
    [self.adStatusBridge atOnAdClick:nil];
    NSLog(@"%s", __FUNCTION__);
}

/**
 * Native ad landing page is presented.
 * @param ad : the ad for native
 */
- (void) apAdNativeDidPresentLanding:(nonnull APAdNative *)ad
{
    
}

/**
 * Native ad landing page is dismissed.
 * @param ad : the ad for native
 */
- (void) apAdNativeDidDismissLanding:(nonnull APAdNative *)ad
{
    
}

/**
 * After ad is clicked, native ad will enter background.
 * @param ad : the ad for native
 */
- (void) apAdNativeApplicationWillEnterBackground:(nonnull APAdNative *)ad
{
    
}

@end
