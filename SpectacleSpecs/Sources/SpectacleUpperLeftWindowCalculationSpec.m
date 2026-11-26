#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleUpperLeftWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleUpperLeftWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheUpperLeftCornerOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionUpperLeft,
                            CGRectMake(0.0f, 441.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheLeftTwoThirdsOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 441.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionUpperLeft,
                            CGRectMake(0.0f, 441.0f, 960.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheLeftOneThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 441.0f, 960.0f, 436.0f),
                            kSpectacleWindowActionUpperLeft,
                            CGRectMake(0.0f, 441.0f, 480.0f, 436.0f));
}

@end
