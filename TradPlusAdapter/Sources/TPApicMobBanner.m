//
//  TPApicMobBanner.m
//  TradPlusDemo
//
//  Created by gtq on 2025/11/24.
//  Copyright © 2025 tradplus. All rights reserved.
//

#import "TPApicMobBanner.h"
#import "TPApicMobBaseManager.h"

@interface TPApicMobBanner ()<APAdBannerViewDelegate>

@property (nonatomic) BOOL isC2SBidding, isLoadSuccess;
@property (nonatomic, strong) APAdBannerView *apBanner;

@end

@implementation TPApicMobBanner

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
    return self.isLoadSuccess;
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
        NSError *loadError = [NSError errorWithDomain:@"apicmob.banner" code:404 userInfo:@{NSLocalizedDescriptionKey : @"C2S banner not ready"}];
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
    NSLog(@"apicmob banner %f, %f", item.bannerSize.width, item.bannerSize.height);
    [TPApicMobBaseManager initSdk:appId];
    CGSize size = CGSizeMake(320, 50);
    APAdBannerSize bannerSize = APAdBannerSize320x50;
    if (item.bannerSize.width == 468) {
        size = CGSizeMake(468, 60);
        bannerSize = APAdBannerSize468x60;
    } else if (item.bannerSize.width == 728) {
        size = CGSizeMake(728, 90);
        bannerSize = APAdBannerSize728x90;
    }
    //通过三方广告对象进行加载
    self.apBanner = [[APAdBannerView alloc] initWithFrame:CGRectMake(0, 0, size.width, size.height) Slot:placementId adSize:bannerSize delegate:self rootViewController:item.bannerRootViewController];
    [self.apBanner setInterval:-1];
    [self.apBanner load];
}

//返回加载完成后的横幅对象
- (id)getCustomObject
{
    return self.apBanner;
}
#pragma mark APAdBannerViewDelegate
- (void) apAdBannerViewDidLoadSuccess:(nonnull APAdBannerView *)ad
{
    self.isLoadSuccess = YES;
    if (self.isC2SBidding) {
        NSString * price = [NSString stringWithFormat:@"%f", ad.ap_ecpm];
        [self finishC2SBiddingWithEcpm:price];
    } else {
        [self AdLoadFinsh];
    }
}

- (void) apAdBannerViewDidLoadFail:(nonnull APAdBannerView *)ad
                         withError:(nonnull NSError *)err
{
    if (self.isC2SBidding) {
        [self failC2SBiddingWithErrorStr:err.localizedDescription];
    } else {
        [self AdLoadFailWithError:err];
    }
    NSLog(@"%s, error = %@", __FUNCTION__, err);
}

- (void) apAdBannerViewDidPresentSuccess:(nonnull APAdBannerView *)ad
{
    [self AdShow];
}

- (void) apAdBannerViewDidClick:(nonnull APAdBannerView *)ad
{
    [self AdClick];
}

@end
