#import <Foundation/Foundation.h>
#import <GoogleMobileAds/GoogleMobileAds.h>

NS_ASSUME_NONNULL_BEGIN

@interface APAdMobAppOpenAdapter : NSObject
- (void)loadAppOpenAdForAdConfiguration:
            (GADMediationAppOpenAdConfiguration *)adConfiguration
                      completionHandler:
                          (GADMediationAppOpenLoadCompletionHandler)completionHandler;
@end

NS_ASSUME_NONNULL_END
