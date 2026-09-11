#import "APAdMobNativeAdapter.h"

#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"

@interface APAdMobNativeAdapter () <APAdNativeDelegate,
                                    APAdNativeVideoViewDelegate,
                                    GADMediationNativeAd>
@property(nonatomic, strong) APAdNative *nativeAd;
@property(nonatomic, copy, nullable) GADMediationNativeLoadCompletionHandler loadCompletionHandler;
@property(nonatomic, strong, nullable) id<GADMediationNativeAdEventDelegate> adEventDelegate;
@property(nonatomic, copy, nullable) NSArray<GADNativeAdImage *> *nativeImages;
@property(nonatomic, strong, nullable) GADNativeAdImage *nativeIcon;
@end

@implementation APAdMobNativeAdapter

- (void)loadNativeAdForAdConfiguration:(GADMediationNativeAdConfiguration *)adConfiguration
                     completionHandler:(GADMediationNativeLoadCompletionHandler)completionHandler {
  self.loadCompletionHandler = completionHandler;
  NSString *slotID = APAdMobSlotIDFromSettings(adConfiguration.credentials.settings);
  if (slotID.length == 0) {
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorInvalidServerParameters,
                                                 @"APSDK native slot ID is missing.")];
    return;
  }

  self.nativeAd = [[APAdNative alloc] initWithSlot:slotID andDelegate:self];
  self.nativeAd.ap_adPresentLandingController = adConfiguration.topViewController;
  [self.nativeAd load];
}

#pragma mark - GADMediatedUnifiedNativeAd assets

- (NSString *)headline {
  return self.nativeAd.ap_adTitle;
}

- (NSArray<GADNativeAdImage *> *)images {
  return self.nativeImages;
}

- (NSString *)body {
  return self.nativeAd.ap_adDescription;
}

- (GADNativeAdImage *)icon {
  return self.nativeIcon;
}

- (NSString *)callToAction {
  return nil;
}

- (NSDecimalNumber *)starRating {
  return nil;
}

- (NSString *)store {
  return nil;
}

- (NSString *)price {
  return nil;
}

- (NSString *)advertiser {
  return nil;
}

- (NSDictionary<NSString *, id> *)extraAssets {
  return nil;
}

- (UIView *)mediaView {
  return self.nativeAd.ap_adVideo;
}

- (BOOL)hasVideoContent {
  return self.nativeAd.ap_adVideo != nil;
}

- (CGFloat)mediaContentAspectRatio {
  UIImage *image = self.nativeAd.ap_adScreenshot;
  if (image.size.height > 0) {
    return image.size.width / image.size.height;
  }
  CGSize videoSize = self.nativeAd.ap_adVideo.bounds.size;
  return videoSize.height > 0 ? videoSize.width / videoSize.height : 0;
}

- (BOOL)handlesUserClicks {
  return YES;
}

- (BOOL)handlesUserImpressions {
  return YES;
}

- (void)didRenderInView:(UIView *)view
       clickableAssetViews:
           (NSDictionary<GADNativeAssetIdentifier, UIView *> *)clickableAssetViews
    nonclickableAssetViews:
        (NSDictionary<GADNativeAssetIdentifier, UIView *> *)nonclickableAssetViews
            viewController:(UIViewController *)viewController {
  self.nativeAd.ap_adPresentLandingController = viewController;
  if (![self.nativeAd registerContainerView:view]) {
    [self.adEventDelegate
        didFailToPresentWithError:APAdMobAdapterError(
                                      APAdMobAdapterErrorNativeAdRegistrationFailed,
                                      @"APSDK failed to register the native ad container view.")];
  }
}

- (void)didUntrackView:(UIView *)view {
  // APSDK does not expose an unregister API. It releases tracking with the native ad instance.
}

- (void)completeLoadWithAd:(id<GADMediationNativeAd>)ad error:(NSError *)error {
  GADMediationNativeLoadCompletionHandler handler;
  @synchronized(self) {
    handler = self.loadCompletionHandler;
    self.loadCompletionHandler = nil;
  }
  if (!handler) {
    return;
  }
  APAdMobRunOnMainQueue(^{
    self.adEventDelegate = handler(ad, error);
  });
}

- (GADNativeAdImage *)nativeImageWithImage:(UIImage *)image URLString:(NSString *)URLString {
  if (image) {
    return [[GADNativeAdImage alloc] initWithImage:image];
  }
  NSURL *URL = URLString.length > 0 ? [NSURL URLWithString:URLString] : nil;
  return URL ? [[GADNativeAdImage alloc] initWithURL:URL scale:1.0] : nil;
}

#pragma mark - APAdNativeDelegate

- (void)apAdNativeDidLoadSuccess:(APAdNative *)ad {
  GADNativeAdImage *mainImage = [self nativeImageWithImage:ad.ap_adScreenshot
                                                 URLString:ad.ap_adScreenshotUrl];
  self.nativeImages = mainImage ? @[ mainImage ] : nil;
  self.nativeIcon = [self nativeImageWithImage:ad.ap_adIcon URLString:ad.ap_adIconUrl];
  ad.ap_adVideo.ap_delegate = self;
  [self completeLoadWithAd:self error:nil];
}

- (void)apAdNativeDidLoadFail:(APAdNative *)ad withError:(NSError *)error {
  [self completeLoadWithAd:nil error:error];
}

- (void)apAdNativeDidPresentSuccess:(APAdNative *)ad {
  [self.adEventDelegate reportImpression];
}

- (void)apAdNativeDidClick:(APAdNative *)ad {
  [self.adEventDelegate reportClick];
}

#pragma mark - APAdNativeVideoViewDelegate

- (void)apAdNativeVideoView:(APAdNativeVideoView *)view
             didChangeState:(APAdNativeVideoState)state {
  switch (state) {
    case APAdNativeVideoStatePlaying:
      [self.adEventDelegate didPlayVideo];
      break;
    case APAdNativeVideoStatePause:
      [self.adEventDelegate didPauseVideo];
      break;
    default:
      break;
  }
}

- (void)apAdNativeVideoViewDidPlayFinish:(APAdNativeVideoView *)view {
  [self.adEventDelegate didEndVideo];
}

@end
