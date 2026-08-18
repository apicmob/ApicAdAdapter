//
//  TPApicMobRewardVideo.m
//  TradPlusDemo
//
//  Created by gtq on 2025/11/24.
//  Copyright © 2025 tradplus. All rights reserved.
//

#import "TPApicMobRewardVideo.h"
#import "TPApicMobBaseManager.h"

@interface TPApicMobRewardVideo ()<APAdRewardVideoDelegate>

@property (nonatomic) BOOL isC2SBidding;
@property (nonatomic, strong) APAdRewardVideo *apVideo;

@end

@implementation TPApicMobRewardVideo

//根据event实现相关流程
- (BOOL)extraActWithEvent:(NSString *)event info:(NSDictionary *)config
{
    if([event isEqualToString:@"C2SBidding"])
    {
        //从三方SDK获取价格
        [self getECPMC2SBidding];
    }
    else if([event isEqualToString:@"LoadAdC2SBidding"])
    {
        //竞价成功后的加载
        [self loadAdC2SBidding];
    }
    else if([event isEqualToString:@"C2SLoss"])
    {
        //竞价失败返回
        [self sendC2SLoss:config];
    }
    else
    {
        return NO;
    }
    return YES;
}

- (void)getECPMC2SBidding
{
    self.isC2SBidding = YES;
    [self loadAdWithWaterfallItem:self.waterfallItem];
}

- (void)sendC2SLoss:(NSDictionary *)config
{
//    if(self.didWin)
//    {
//        return;
//    }
    //向三方上报loss
//    NSString *topPirce = config[@"topPirce"];//最高价
//    NSString *topPirce_cny = config[@"topPirce_cny"];//最高价人民币
}

//三方API确认广告是否有效
- (BOOL)isReady
{
    return self.apVideo.ap_isReady;
}

//竞价成功后的加载流程
- (void)loadAdC2SBidding
{
    if([self isReady])
    {
        //由于在获取ECPM时已经成功加载广告，此时则直接返回加载成功
        [self AdLoadFinsh];
    }
    else
    {
        //广告无效时返回加载失败
        NSError *loadError = [NSError errorWithDomain:@"apicmob.rewardVideo" code:404 userInfo:@{NSLocalizedDescriptionKey : @"C2S video not ready"}];
        [self AdLoadFailWithError:loadError];
    }
}

//获取ECPM成功
- (void)finishC2SBiddingWithEcpm:(NSString *)ecpmStr
{
    //三方版本号
    NSString *version = [TPApicMobBaseManager sdkVersion];
    if(version == nil)
    {
        version = @"";
    }
    if(ecpmStr == nil)
    {
        ecpmStr = @"0";
    }
    //通过接口向TradPlusSDK回传ecpm和三方版本号
    NSDictionary *dic = @{@"ecpm":ecpmStr,@"version":version};
    [self ADLoadExtraCallbackWithEvent:@"C2SBiddingFinish" info:dic];
}

//获取ECPM失败
- (void)failC2SBiddingWithErrorStr:(NSString *)errorStr
{
    NSDictionary *dic = @{@"error":errorStr};
    [self ADLoadExtraCallbackWithEvent:@"C2SBiddingFail" info:dic];
}
//通过三方SDK广告对象进行加载操作
- (void)loadAdWithWaterfallItem:(TradPlusAdWaterfallItem *)item
{
    NSString * appId = item.config[@"app_id"];
    NSString *placementId = item.config[@"slot_id"];
    if(placementId == nil || appId == nil)
    {
        [self AdConfigError];
        return;
    }
    [TPApicMobBaseManager initSdk:appId];
    //通过三方广告对象进行加载
    self.apVideo = [[APAdRewardVideo alloc] initWithSlot:placementId andDelegate:self];
    [self.apVideo load];
}

- (void)showAdFromRootViewController:(UIViewController *)rootViewController
{
    [self.apVideo presentWithViewController:rootViewController];
}

- (void) apAdRewardVideoDidLoadSuccess:(nonnull APAdRewardVideo *)ad
{
    if (self.isC2SBidding) {
        NSString * price = [NSString stringWithFormat:@"%f", ad.ap_ecpm];
        [self finishC2SBiddingWithEcpm:price];
    } else {
        [self AdLoadFinsh];
    }
}

- (void) apAdRewardVideoDidLoadFail:(nonnull APAdRewardVideo *)ad withError:(nonnull NSError *)err
{
    if (self.isC2SBidding) {
        [self failC2SBiddingWithErrorStr:err.localizedDescription];
    } else {
        [self AdLoadFailWithError:err];
    }
}

/**
 * RewardVideo ad slot presented successfully.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidPresentSuccess:(nonnull APAdRewardVideo *)ad
{
    [self AdShow];
}

/**
 * RewardVideo ad slot failed to present.
 * @param ad : the ad for rewardVideo
 * @param err : the reason of error
 */
- (void) apAdRewardVideoDidPresentFail:(nonnull APAdRewardVideo *)ad withError:(nonnull NSError *)err
{
    [self AdShowFailWithError:err];
}

/**
 * RewardVideo ad is clicked.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidClick:(nonnull APAdRewardVideo *)ad
{
    [self AdClick];
}

/**
 * RewardVideo ad is play complete.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidPlayComplete:(nonnull APAdRewardVideo *)ad
{
    [self showFinish];
    [self AdRewardedWithInfo:nil];
}

/**
 * RewardVideo ad is dismissed.
 * @param ad : the ad for rewardVideo
 */
- (void) apAdRewardVideoDidDismiss:(nonnull APAdRewardVideo *)ad
{
    [self AdClose];
}
@end
