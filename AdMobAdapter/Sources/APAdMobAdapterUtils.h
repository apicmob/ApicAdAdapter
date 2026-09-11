#import <Foundation/Foundation.h>
#import <GoogleMobileAds/GoogleMobileAds.h>

#import "APAdMobAdapterConstants.h"

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSError *APAdMobAdapterError(APAdMobAdapterErrorCode code,
                                               NSString *description);
FOUNDATION_EXPORT NSString *_Nullable APAdMobAppIDFromSettings(
    NSDictionary<NSString *, id> *settings);
FOUNDATION_EXPORT NSString *_Nullable APAdMobSlotIDFromSettings(
    NSDictionary<NSString *, id> *settings);
FOUNDATION_EXPORT GADVersionNumber APAdMobVersionNumberFromString(NSString *version);
FOUNDATION_EXPORT void APAdMobRunOnMainQueue(dispatch_block_t block);

NS_ASSUME_NONNULL_END
