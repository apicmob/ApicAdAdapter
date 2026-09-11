#import "APAdMobAppOpenAdapter.h"

#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"

@interface APAdMobAppOpenAdapter () <APAdSplashDelegate, GADMediationAppOpenAd>
@property(nonatomic, strong) APAdSplash *splashAd;
@property(nonatomic, copy, nullable) GADMediationAppOpenLoadCompletionHandler loadCompletionHandler;
@property(nonatomic, strong, nullable) id<GADMediationAppOpenAdEventDelegate> adEventDelegate;
@property(nonatomic) BOOL loaded;
@end

@implementation APAdMobAppOpenAdapter

- (void)loadAppOpenAdForAdConfiguration:
            (GADMediationAppOpenAdConfiguration *)adConfiguration
                      completionHandler:
                          (GADMediationAppOpenLoadCompletionHandler)completionHandler {
  self.loadCompletionHandler = completionHandler;
  NSString *slotID = APAdMobSlotIDFromSettings(adConfiguration.credentials.settings);
  if (slotID.length == 0) {
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorInvalidServerParameters,
                                                 @"APSDK splash slot ID is missing.")];
    return;
  }

  self.splashAd = [[APAdSplash alloc] initWithSlot:slotID andDelegate:self];
  [self.splashAd load];
}

- (void)presentFromViewController:(UIViewController *)viewController {
  if (!self.loaded) {
    [self.adEventDelegate
        didFailToPresentWithError:APAdMobAdapterError(APAdMobAdapterErrorAdNotReady,
                                                       @"APSDK splash ad is not ready.")];
    return;
  }
  self.loaded = NO;
  [self.splashAd presentWithViewController:viewController];
}

- (void)completeLoadWithAd:(id<GADMediationAppOpenAd>)ad error:(NSError *)error {
  GADMediationAppOpenLoadCompletionHandler handler;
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

- (void)apAdSplashDidLoadSuccess:(APAdSplash *)ad {
  self.loaded = YES;
  [self completeLoadWithAd:self error:nil];
}

- (void)apAdSplashDidLoadFail:(APAdSplash *)ad withError:(NSError *)error {
  [self completeLoadWithAd:nil error:error];
}

- (void)apAdSplashDidPresentSuccess:(APAdSplash *)ad {
  [self.adEventDelegate willPresentFullScreenView];
  [self.adEventDelegate reportImpression];
}

- (void)apAdSplashDidPresentFail:(APAdSplash *)ad withError:(NSError *)error {
  [self.adEventDelegate didFailToPresentWithError:error];
}

- (void)apAdSplashDidClick:(APAdSplash *)ad {
  [self.adEventDelegate reportClick];
}

- (void)apAdSplashDidDismiss:(APAdSplash *)ad {
  [self.adEventDelegate willDismissFullScreenView];
  [self.adEventDelegate didDismissFullScreenView];
}

@end
