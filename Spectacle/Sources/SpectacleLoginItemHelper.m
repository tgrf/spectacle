#import <ServiceManagement/ServiceManagement.h>

#import "SpectacleLoginItemHelper.h"

@implementation SpectacleLoginItemHelper

// SMAppService.mainAppService always refers to the running application, so the bundle argument is
// only checked to make sure callers are asking about the main bundle.

+ (BOOL)isLoginItemEnabledForBundle:(NSBundle *)bundle
{
  NSAssert([bundle isEqual:NSBundle.mainBundle], @"Login items are only supported for the main bundle.");
  SMAppServiceStatus status = SMAppService.mainAppService.status;
  return status == SMAppServiceStatusEnabled || status == SMAppServiceStatusRequiresApproval;
}

+ (void)enableLoginItemForBundle:(NSBundle *)bundle
{
  NSAssert([bundle isEqual:NSBundle.mainBundle], @"Login items are only supported for the main bundle.");
  NSError *error;
  if (![SMAppService.mainAppService registerAndReturnError:&error]) {
    NSLog(@"Unable to register the login item: %@", error);
  }
  if (SMAppService.mainAppService.status == SMAppServiceStatusRequiresApproval) {
    [SMAppService openSystemSettingsLoginItems];
  }
}

+ (void)disableLoginItemForBundle:(NSBundle *)bundle
{
  NSAssert([bundle isEqual:NSBundle.mainBundle], @"Login items are only supported for the main bundle.");
  NSError *error;
  if (![SMAppService.mainAppService unregisterAndReturnError:&error]) {
    NSLog(@"Unable to unregister the login item: %@", error);
  }
}

@end
