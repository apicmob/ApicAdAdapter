#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSString *const APAdMobAdapterErrorDomain;
FOUNDATION_EXPORT NSString *const APAdMobAdapterVersion;

typedef NS_ENUM(NSInteger, APAdMobAdapterErrorCode) {
  APAdMobAdapterErrorInvalidServerParameters = 101,
  APAdMobAdapterErrorUnsupportedBannerSize = 102,
  APAdMobAdapterErrorAdNotReady = 103,
  APAdMobAdapterErrorSDKInitializationFailed = 104,
  APAdMobAdapterErrorNativeAdRegistrationFailed = 105,
};

NS_ASSUME_NONNULL_END
