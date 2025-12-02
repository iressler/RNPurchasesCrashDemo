#import "AppDelegate.h"
#import "RNPurchasesCrashDemo-Swift.h"
#import <React/RCTBundleURLProvider.h>

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
  [self setAutomaticallyLoadReactNativeWindow:false];
  self.moduleName = @"RNPurchasesCrashDemo";
  // You can add your custom initial props in the dictionary below.
  // They will be passed down to the ViewController used by React Native.
  self.initialProps = @{};

  return [super application:application didFinishLaunchingWithOptions:launchOptions];
}

- (NSURL *)sourceURLForBridge:(RCTBridge *)bridge
{
  return [self bundleURL];
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
  [self setupUI];
}

-(void)applicationDidBecomeActive:(UIApplication *)application {
  [self setupUI];
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
//  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t) (5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    [self setupBackgroundUI];
    [self.bridge invalidate];
    self.bridge = nil;
//  });
}



- (NSURL *)bundleURL
{
#if DEBUG
  return [[RCTBundleURLProvider sharedSettings] jsBundleURLForBundleRoot:@"index"];
#else
  return [[NSBundle mainBundle] URLForResource:@"main" withExtension:@"jsbundle"];
#endif
}

@end
