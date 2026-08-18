//
//  ToponAppicAdNativeObject.m
//  iOSDemo
//
//  Created by gtq on 2026/4/9.
//

#import "ToponAppicAdNativeObject.h"

@interface ToponAppicAdNativeObject ()

@property (nonatomic, strong) ATNativeAdRenderConfig *configuration;

@end

@implementation ToponAppicAdNativeObject

#pragma mark - 推荐实现，释放资源
- (void)dealloc {
    self.adNative = nil;
}

#pragma mark - 必须实现，获取配置并设置给自定义广告平台 SDK
- (void)setNativeADConfiguration:(ATNativeAdRenderConfig *)configuration {
    self.configuration = configuration;
    self.adNative.ap_adPresentLandingController = configuration.rootViewController;
}

#pragma mark - 必须实现，根据渲染类型注册容器
- (void)registerClickableViews:(NSArray<UIView *> *)clickableViews withContainer:(UIView *)container registerArgument:(ATNativeRegisterArgument *)registerArgument {
     
    if (self.nativeAdRenderType == ATNativeAdRenderExpress) {
        return;
    }
    [self slefRenderRenderClickableViews:clickableViews withContainer:container registerArgument:registerArgument];
}


#pragma mark - 自渲染
- (void)slefRenderRenderClickableViews:(NSArray<UIView *> *)clickableViews withContainer:(UIView *)container registerArgument:(ATNativeRegisterArgument *)registerArgument {
    
    UIViewController *rootVC = self.configuration.rootViewController;
    if (rootVC == nil) {
        rootVC = [ATGeneralManage getCurrentViewControllerWithWindow:nil];
    }
    self.adNative.ap_adPresentLandingController = rootVC;

    if (self.adNative) {
        [self.adNative registerContainerView:container];
    }
}

@end
