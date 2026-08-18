//
//  ToponAppicAdVideoDelegate.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdVideoDelegate.h"

@implementation ToponAppicAdVideoDelegate

- (void) apAdRewardVideoDidLoadSuccess:(nonnull APAdRewardVideo *)ad
{
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoCached" type:ATLogTypeExternal];
    NSDictionary * extraDic = [ToponAppicBaseAdapter getC2SInfo:ad.ap_ecpm currency:ad.ap_currency];
    [self.adStatusBridge atOnRewardedAdLoadedExtra:extraDic];
}

- (void) apAdRewardVideoDidLoadFail:(nonnull APAdRewardVideo *)ad withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoError" type:ATLogTypeExternal];
    // 广告加载失败回调
    [self.adStatusBridge atOnAdLoadFailed:err adExtra:nil];
}

/**
 * RewardVideo ad slot presented successfully.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidPresentSuccess:(nonnull APAdRewardVideo *)ad
{
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoShow" type:ATLogTypeExternal];
    // 广告展示成功回调
    [self.adStatusBridge atOnAdShow:nil];
}

/**
 * RewardVideo ad slot failed to present.
 * @param ad : the ad for rewardVideo
 * @param err : the reason of error
 */
- (void) apAdRewardVideoDidPresentFail:(nonnull APAdRewardVideo *)ad withError:(nonnull NSError *)err
{
    NSLog(@"%s err = %@", __FUNCTION__, err);
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoRenderFail" type:ATLogTypeExternal];
    [self.adStatusBridge atOnAdShowFailed:err extra:nil];
}

/**
 * RewardVideo ad is clicked.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidClick:(nonnull APAdRewardVideo *)ad
{
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoClicked" type:ATLogTypeExternal];
    [self.adStatusBridge atOnAdClick:nil];
}

/**
 * RewardVideo ad is play complete.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidPlayComplete:(nonnull APAdRewardVideo *)ad
{
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoFinish" type:ATLogTypeExternal];
    // 视频播放完成回调
    [self.adStatusBridge atOnAdVideoEnd:nil];
    [self.adStatusBridge atOnRewardedVideoAdRewarded];
}

/**
 * RewardVideo ad is dismissed.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidDismiss:(nonnull APAdRewardVideo *)ad
{
    [ATAdLogger logMessage:@"ToponAppicAdVideoDelegate::msRewardVideoClosed" type:ATLogTypeExternal];
    [self.adStatusBridge atOnAdClosed:nil];
}

@end
