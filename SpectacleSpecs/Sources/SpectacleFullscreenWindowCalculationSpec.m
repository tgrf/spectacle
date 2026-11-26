#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleFullscreenWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleFullscreenWindowCalculationSpec

- (void)testCalculateAFullscreenWindowsCGRect
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionFullscreen,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 873.0f));
}

@end
