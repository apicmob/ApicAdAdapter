#import "APAdMobAdapterUtils.h"

NSString *const APAdMobAdapterErrorDomain = @"com.appic.admob.adapter";
NSString *const APAdMobAdapterVersion = @"1.0.0.0";

NSError *APAdMobAdapterError(APAdMobAdapterErrorCode code, NSString *description) {
  NSDictionary *userInfo = @{
    NSLocalizedDescriptionKey : description,
    NSLocalizedFailureReasonErrorKey : description,
  };
  return [NSError errorWithDomain:APAdMobAdapterErrorDomain code:code userInfo:userInfo];
}

static NSDictionary<NSString *, id> *APAdMobNormalizedSettings(
    NSDictionary<NSString *, id> *settings) {
  id parameter = settings[@"parameter"];
  if (![parameter isKindOfClass:[NSString class]]) {
    return settings;
  }

  NSData *data = [(NSString *)parameter dataUsingEncoding:NSUTF8StringEncoding];
  if (!data) {
    return settings;
  }

  id JSON = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
  if (![JSON isKindOfClass:[NSDictionary class]]) {
    return settings;
  }

  NSMutableDictionary<NSString *, id> *normalized = [(NSDictionary *)JSON mutableCopy];
  [normalized addEntriesFromDictionary:settings];
  return normalized;
}

static NSString *APAdMobStringForKeys(NSDictionary<NSString *, id> *settings,
                                      NSArray<NSString *> *keys) {
  for (NSString *key in keys) {
    id value = settings[key];
    if ([value isKindOfClass:[NSString class]] && [(NSString *)value length] > 0) {
      return value;
    }
    if ([value isKindOfClass:[NSNumber class]]) {
      return [(NSNumber *)value stringValue];
    }
  }
  return nil;
}

NSString *APAdMobAppIDFromSettings(NSDictionary<NSString *, id> *settings) {
  NSDictionary *normalized = APAdMobNormalizedSettings(settings);
  return APAdMobStringForKeys(normalized, @[ @"app_id", @"appId", @"appid" ]);
}

NSString *APAdMobSlotIDFromSettings(NSDictionary<NSString *, id> *settings) {
  NSDictionary *normalized = APAdMobNormalizedSettings(settings);
  NSString *slotID = APAdMobStringForKeys(
      normalized, @[ @"slot_id", @"slotId", @"placement_id", @"placementId", @"ad_unit" ]);
  if (slotID.length > 0) {
    return slotID;
  }

  id parameter = settings[@"parameter"];
  if ([parameter isKindOfClass:[NSString class]]) {
    NSString *string = parameter;
    NSData *data = [string dataUsingEncoding:NSUTF8StringEncoding];
    id JSON = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    if (![JSON isKindOfClass:[NSDictionary class]]) {
      NSString *trimmed = [string stringByTrimmingCharactersInSet:
                                      NSCharacterSet.whitespaceAndNewlineCharacterSet];
      return trimmed.length > 0 ? trimmed : nil;
    }
  }
  return nil;
}

GADVersionNumber APAdMobVersionNumberFromString(NSString *version) {
  NSArray<NSString *> *components = [version componentsSeparatedByString:@"."];
  GADVersionNumber result = {0};
  if (components.count > 0) {
    result.majorVersion = components[0].integerValue;
  }
  if (components.count > 1) {
    result.minorVersion = components[1].integerValue;
  }
  if (components.count > 2) {
    result.patchVersion = components[2].integerValue;
    if (components.count > 3) {
      result.patchVersion = result.patchVersion * 100 + components[3].integerValue;
    }
  }
  return result;
}

void APAdMobRunOnMainQueue(dispatch_block_t block) {
  if ([NSThread isMainThread]) {
    block();
  } else {
    dispatch_async(dispatch_get_main_queue(), block);
  }
}
