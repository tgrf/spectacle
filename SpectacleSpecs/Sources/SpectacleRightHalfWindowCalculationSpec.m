#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleRightHalfWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleRightHalfWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheRightHalfOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionRightHalf,
                            CGRectMake(720.0f, 4.0f, 720.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheRightTwoThirdsOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(720.0f, 4.0f, 720.0f, 873.0f),
                            kSpectacleWindowActionRightHalf,
                            CGRectMake(480.0f, 4.0f, 960.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheRightOneThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(480.0f, 4.0f, 960.0f, 873.0f),
                            kSpectacleWindowActionRightHalf,
                            CGRectMake(960.0f, 4.0f, 480.0f, 873.0f));
}

@end
