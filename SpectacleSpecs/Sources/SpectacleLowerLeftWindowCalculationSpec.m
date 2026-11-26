#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleLowerLeftWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleLowerLeftWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheLowerLeftCornerOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionLowerLeft,
                            CGRectMake(0.0f, 4.0f, 720.0f, 436.0f));
}

@end
