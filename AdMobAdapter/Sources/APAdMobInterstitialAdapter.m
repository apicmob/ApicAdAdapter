#import "APAdMobInterstitialAdapter.h"

#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"

@interface APAdMobInterstitialAdapter () <APAdInterstitialDelegate, GADMediationInterstitialAd>
@property(nonatomic, strong) APAdInterstitial *interstitial;
@property(nonatomic, copy, nullable)
    GADMediationInterstitialLoadCompletionHandler loadCompletionHandler;
@property(nonatomic, strong, nullable) id<GADMediationInterstitialAdEventDelegate> adEventDelegate;
@end

@implementation APAdMobInterstitialAdapter

- (void)loadInterstitialForAdConfiguration:
            (GADMediationInterstitialAdConfiguration *)adConfiguration
                         completionHandler:
                             (GADMediationInterstitialLoadCompletionHandler)completionHandler {
  self.loadCompletionHandler = completionHandler;
  NSString *slotID = APAdMobSlotIDFromSettings(adConfiguration.credentials.settings);
  if (slotID.length == 0) {
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorInvalidServerParameters,
                                                 @"APSDK interstitial slot ID is missing.")];
    return;
  }

  self.interstitial = [[APAdInterstitial alloc] initWithSlot:slotID andDelegate:self];
  [self.interstitial load];
}

- (void)presentFromViewController:(UIViewController *)viewController {
  if (!self.interstitial.ap_isReady) {
    [self.adEventDelegate
        didFailToPresentWithError:APAdMobAdapterError(APAdMobAdapterErrorAdNotReady,
                                                       @"APSDK interstitial is not ready.")];
    return;
  }
  [self.interstitial presentWithViewController:viewController];
}

- (void)completeLoadWithAd:(id<GADMediationInterstitialAd>)ad error:(NSError *)error {
  GADMediationInterstitialLoadCompletionHandler handler;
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

- (void)apAdInterstitialDidLoadSuccess:(APAdInterstitial *)ad {
  [self completeLoadWithAd:self error:nil];
}

- (void)apAdInterstitialDidLoadFail:(APAdInterstitial *)ad withError:(NSError *)error {
  [self completeLoadWithAd:nil error:error];
}

- (void)apAdInterstitialDidPresentSuccess:(APAdInterstitial *)ad {
  [self.adEventDelegate willPresentFullScreenView];
  [self.adEventDelegate reportImpression];
}

- (void)apAdInterstitialDidPresentFail:(APAdInterstitial *)ad withError:(NSError *)error {
  [self.adEventDelegate didFailToPresentWithError:error];
}

- (void)apAdInterstitialDidClick:(APAdInterstitial *)ad {
  [self.adEventDelegate reportClick];
}

- (void)apAdInterstitialDidDismiss:(APAdInterstitial *)ad {
  [self.adEventDelegate willDismissFullScreenView];
  [self.adEventDelegate didDismissFullScreenView];
}

@end
