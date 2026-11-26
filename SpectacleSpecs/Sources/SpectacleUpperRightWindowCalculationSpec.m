#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleUpperRightWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleUpperRightWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheUpperRightCornerOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionUpperRight,
                            CGRectMake(720.0f, 441.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheUpperRightTwoThirdsCornerOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(720.0f, 441.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionUpperRight,
                            CGRectMake(480.0f, 441.0f, 960.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheUpperRightOneThirdCornerOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(480.0f, 441.0f, 960.0f, 436.0f),
                            kSpectacleWindowActionUpperRight,
                            CGRectMake(960.0f, 441.0f, 480.0f, 436.0f));
}

@end
