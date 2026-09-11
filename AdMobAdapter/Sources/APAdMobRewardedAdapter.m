#import "APAdMobRewardedAdapter.h"

#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"

@interface APAdMobRewardedAdapter () <APAdRewardVideoDelegate, GADMediationRewardedAd>
@property(nonatomic, strong) APAdRewardVideo *rewardedAd;
@property(nonatomic, copy, nullable) GADMediationRewardedLoadCompletionHandler loadCompletionHandler;
@property(nonatomic, strong, nullable) id<GADMediationRewardedAdEventDelegate> adEventDelegate;
@property(nonatomic) BOOL videoEnded;
@property(nonatomic) BOOL rewardReported;
@end

@implementation APAdMobRewardedAdapter

- (void)loadRewardedAdForAdConfiguration:
            (GADMediationRewardedAdConfiguration *)adConfiguration
                       completionHandler:
                           (GADMediationRewardedLoadCompletionHandler)completionHandler {
  self.loadCompletionHandler = completionHandler;
  NSString *slotID = APAdMobSlotIDFromSettings(adConfiguration.credentials.settings);
  if (slotID.length == 0) {
    [self completeLoadWithAd:nil
                       error:APAdMobAdapterError(APAdMobAdapterErrorInvalidServerParameters,
                                                 @"APSDK rewarded slot ID is missing.")];
    return;
  }

  self.rewardedAd = [[APAdRewardVideo alloc] initWithSlot:slotID andDelegate:self];
  [self.rewardedAd load];
}

- (void)presentFromViewController:(UIViewController *)viewController {
  if (!self.rewardedAd.ap_isReady) {
    [self.adEventDelegate
        didFailToPresentWithError:APAdMobAdapterError(APAdMobAdapterErrorAdNotReady,
                                                       @"APSDK rewarded ad is not ready.")];
    return;
  }
  [self.rewardedAd presentWithViewController:viewController];
}

- (void)completeLoadWithAd:(id<GADMediationRewardedAd>)ad error:(NSError *)error {
  GADMediationRewardedLoadCompletionHandler handler;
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

- (void)apAdRewardVideoDidLoadSuccess:(APAdRewardVideo *)ad {
  [self completeLoadWithAd:self error:nil];
}

- (void)apAdRewardVideoDidLoadFail:(APAdRewardVideo *)ad withError:(NSError *)error {
  [self completeLoadWithAd:nil error:error];
}

- (void)apAdRewardVideoDidPresentSuccess:(APAdRewardVideo *)ad {
  [self.adEventDelegate willPresentFullScreenView];
  [self.adEventDelegate reportImpression];
  [self.adEventDelegate didStartVideo];
}

- (void)apAdRewardVideoDidPresentFail:(APAdRewardVideo *)ad withError:(NSError *)error {
  [self.adEventDelegate didFailToPresentWithError:error];
}

- (void)apAdRewardVideoDidClick:(APAdRewardVideo *)ad {
  [self.adEventDelegate reportClick];
}

- (void)apAdRewardVideoDidPlayComplete:(APAdRewardVideo *)ad {
  if (!self.videoEnded) {
    self.videoEnded = YES;
    [self.adEventDelegate didEndVideo];
  }
  if (!self.rewardReported) {
    self.rewardReported = YES;
    [self.adEventDelegate didRewardUser];
  }
}

- (void)apAdRewardVideoDidDismiss:(APAdRewardVideo *)ad {
  if (!self.videoEnded) {
    self.videoEnded = YES;
    [self.adEventDelegate didEndVideo];
  }
  [self.adEventDelegate willDismissFullScreenView];
  [self.adEventDelegate didDismissFullScreenView];
}

@end
