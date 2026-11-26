#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleCenterWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleCenterWindowCalculationSpec

- (void)testCalculateACenteredWindowsCGRect
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionCenter,
                            CGRectMake(438.0f, 249.0f, 564.0f, 384.0f));
}

@end
