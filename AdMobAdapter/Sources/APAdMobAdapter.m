#import "APAdMobAdapter.h"

#import <APSDK/APPch.h>

#import "APAdMobAdapterUtils.h"
#import "APAdMobAppOpenAdapter.h"
#import "APAdMobBannerAdapter.h"
#import "APAdMobInterstitialAdapter.h"
#import "APAdMobNativeAdapter.h"
#import "APAdMobRewardedAdapter.h"

@interface APAdMobSDKInitializer : NSObject <APSDKDelegate>
@property(nonatomic) BOOL initializing;
@property(nonatomic) BOOL initialized;
@property(nonatomic, strong) NSMutableArray *completionHandlers;
+ (instancetype)sharedInstance;
- (void)initializeWithAppID:(NSString *)appID
                 completion:(GADMediationAdapterSetUpCompletionBlock)completion;
@end

@implementation APAdMobSDKInitializer

+ (instancetype)sharedInstance {
  static APAdMobSDKInitializer *initializer;
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    initializer = [[APAdMobSDKInitializer alloc] init];
    initializer.completionHandlers = [NSMutableArray array];
  });
  return initializer;
}

- (void)initializeWithAppID:(NSString *)appID
                 completion:(GADMediationAdapterSetUpCompletionBlock)completion {
  @synchronized(self) {
    if (self.initialized) {
      completion(nil);
      return;
    }
    [self.completionHandlers addObject:[completion copy]];
    if (self.initializing) {
      return;
    }
    self.initializing = YES;
  }

  APAdMobRunOnMainQueue(^{
    [[APSDK sharedInstance] initWithAppId:appID andDelegate:self];
  });
}

- (void)sdkDidInitialize {
  [self completeInitializationWithError:nil];
}

- (void)sdkFailedToInitializeWithError:(NSError *)error {
  NSError *adapterError = APAdMobAdapterError(
      APAdMobAdapterErrorSDKInitializationFailed,
      error.localizedDescription.length > 0 ? error.localizedDescription
                                            : @"APSDK failed to initialize.");
  [self completeInitializationWithError:adapterError];
}

- (void)completeInitializationWithError:(NSError *)error {
  NSArray *handlers;
  @synchronized(self) {
    self.initializing = NO;
    self.initialized = (error == nil);
    handlers = [self.completionHandlers copy];
    [self.completionHandlers removeAllObjects];
  }
  for (GADMediationAdapterSetUpCompletionBlock handler in handlers) {
    handler(error);
  }
}

@end

@implementation APAdMobAdapter {
  APAdMobAppOpenAdapter *_appOpenAdapter;
  APAdMobBannerAdapter *_bannerAdapter;
  APAdMobInterstitialAdapter *_interstitialAdapter;
  APAdMobNativeAdapter *_nativeAdapter;
  APAdMobRewardedAdapter *_rewardedAdapter;
}

+ (GADVersionNumber)adapterVersion {
  return APAdMobVersionNumberFromString(APAdMobAdapterVersion);
}

+ (GADVersionNumber)adSDKVersion {
  NSString *version = [[APSDK sharedInstance] sdkVersion];
  return APAdMobVersionNumberFromString(version ?: @"0.0.0");
}

+ (Class<GADAdNetworkExtras>)networkExtrasClass {
  return Nil;
}

+ (void)setUpWithConfiguration:(GADMediationServerConfiguration *)configuration
             completionHandler:(GADMediationAdapterSetUpCompletionBlock)completionHandler {
  NSString *appID;
  for (GADMediationCredentials *credentials in configuration.credentials) {
    appID = APAdMobAppIDFromSettings(credentials.settings);
    if (appID.length > 0) {
      break;
    }
  }

  if (appID.length == 0) {
    completionHandler(APAdMobAdapterError(
        APAdMobAdapterErrorInvalidServerParameters,
        @"APSDK app ID is missing. Configure app_id/appId, or pass JSON containing appId and "
         "slotId in the custom event parameter."));
    return;
  }

  [[APAdMobSDKInitializer sharedInstance] initializeWithAppID:appID
                                                   completion:completionHandler];
}

- (void)loadBannerForAdConfiguration:(GADMediationBannerAdConfiguration *)adConfiguration
                   completionHandler:(GADMediationBannerLoadCompletionHandler)completionHandler {
  _bannerAdapter = [[APAdMobBannerAdapter alloc] init];
  [_bannerAdapter loadBannerForAdConfiguration:adConfiguration
                             completionHandler:completionHandler];
}

- (void)loadInterstitialForAdConfiguration:
            (GADMediationInterstitialAdConfiguration *)adConfiguration
                         completionHandler:
                             (GADMediationInterstitialLoadCompletionHandler)completionHandler {
  _interstitialAdapter = [[APAdMobInterstitialAdapter alloc] init];
  [_interstitialAdapter loadInterstitialForAdConfiguration:adConfiguration
                                         completionHandler:completionHandler];
}

- (void)loadRewardedAdForAdConfiguration:
            (GADMediationRewardedAdConfiguration *)adConfiguration
                       completionHandler:
                           (GADMediationRewardedLoadCompletionHandler)completionHandler {
  _rewardedAdapter = [[APAdMobRewardedAdapter alloc] init];
  [_rewardedAdapter loadRewardedAdForAdConfiguration:adConfiguration
                                   completionHandler:completionHandler];
}

- (void)loadRewardedInterstitialAdForAdConfiguration:
            (GADMediationRewardedAdConfiguration *)adConfiguration
                                   completionHandler:
                                       (GADMediationRewardedLoadCompletionHandler)completionHandler {
  [self loadRewardedAdForAdConfiguration:adConfiguration completionHandler:completionHandler];
}

- (void)loadAppOpenAdForAdConfiguration:
            (GADMediationAppOpenAdConfiguration *)adConfiguration
                      completionHandler:
                          (GADMediationAppOpenLoadCompletionHandler)completionHandler {
  _appOpenAdapter = [[APAdMobAppOpenAdapter alloc] init];
  [_appOpenAdapter loadAppOpenAdForAdConfiguration:adConfiguration
                                 completionHandler:completionHandler];
}

- (void)loadNativeAdForAdConfiguration:(GADMediationNativeAdConfiguration *)adConfiguration
                     completionHandler:(GADMediationNativeLoadCompletionHandler)completionHandler {
  _nativeAdapter = [[APAdMobNativeAdapter alloc] init];
  [_nativeAdapter loadNativeAdForAdConfiguration:adConfiguration
                               completionHandler:completionHandler];
}

@end
