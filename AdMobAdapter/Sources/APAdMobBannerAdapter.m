#import "APAdMobBannerAdapter.h"

#import <math.h>
#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"

@interface APAdMobBannerAdapter () <APAdBannerViewDelegate, GADMediationBannerAd>
@property(nonatomic, strong) APAdBannerView *bannerView;
@property(nonatomic, copy, nullable) GADMediationBannerLoadCompletionHandler loadCompletionHandler;
@property(nonatomic, strong, nullable) id<GADMediationBannerAdEventDelegate> adEventDelegate;
@end

@implementation APAdMobBannerAdapter

- (void)loadBannerForAdConfiguration:(GADMediationBannerAdConfiguration *)adConfiguration
                   completionHandler:(GADMediationBannerLoadCompletionHandler)completionHandler {
  self.loadCompletionHandler = completionHandler;
  NSString *slotID = APAdMobSlotIDFromSettings(adConfiguration.credentials.settings);
  if (slotID.length == 0) {
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorInvalidServerParameters,
                                                 @"APSDK banner slot ID is missing.")];
    return;
  }

  CGSize requestedSize = CGSizeFromGADAdSize(adConfiguration.adSize);
  APAdBannerSize bannerSize;
  CGSize APSDKSize;
  if (fabs(requestedSize.width - 320.0) < 1.0 && fabs(requestedSize.height - 50.0) < 1.0) {
    bannerSize = APAdBannerSize320x50;
    APSDKSize = CGSizeMake(320, 50);
  } else if (fabs(requestedSize.width - 468.0) < 1.0 &&
             fabs(requestedSize.height - 60.0) < 1.0) {
    bannerSize = APAdBannerSize468x60;
    APSDKSize = CGSizeMake(468, 60);
  } else if (fabs(requestedSize.width - 728.0) < 1.0 &&
             fabs(requestedSize.height - 90.0) < 1.0) {
    bannerSize = APAdBannerSize728x90;
    APSDKSize = CGSizeMake(728, 90);
  } else {
    NSString *message = [NSString
        stringWithFormat:@"APSDK does not support the requested banner size %@. Supported sizes "
                         "are 320x50, 468x60, and 728x90.",
                         NSStringFromGADAdSize(adConfiguration.adSize)];
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorUnsupportedBannerSize,
                                                 message)];
    return;
  }

  self.bannerView = [[APAdBannerView alloc]
      initWithFrame:(CGRect){CGPointZero, APSDKSize}
               Slot:slotID
             adSize:bannerSize
           delegate:self
 rootViewController:adConfiguration.topViewController];
    [self.bannerView setInterval:-1];
  [self.bannerView load];
}

- (UIView *)view {
  return self.bannerView;
}

- (void)completeLoadWithAd:(id<GADMediationBannerAd>)ad error:(NSError *)error {
  GADMediationBannerLoadCompletionHandler handler;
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

- (void)apAdBannerViewDidLoadSuccess:(APAdBannerView *)ad {
  [self completeLoadWithAd:self error:nil];
}

- (void)apAdBannerViewDidLoadFail:(APAdBannerView *)ad withError:(NSError *)error {
  [self completeLoadWithAd:nil error:error];
}

- (void)apAdBannerViewDidPresentSuccess:(APAdBannerView *)ad {
  [self.adEventDelegate reportImpression];
}

- (void)apAdBannerViewDidClick:(APAdBannerView *)ad {
  [self.adEventDelegate reportClick];
}

@end
