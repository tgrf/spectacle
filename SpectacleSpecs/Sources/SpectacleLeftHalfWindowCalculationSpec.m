#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleLeftHalfWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleLeftHalfWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheLeftHalfOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionLeftHalf,
                            CGRectMake(0.0f, 4.0f, 720.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheLeftTwoThirdsOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 720.0f, 873.0f),
                            kSpectacleWindowActionLeftHalf,
                            CGRectMake(0.0f, 4.0f, 960.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheLeftOneThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 960.0f, 873.0f),
                            kSpectacleWindowActionLeftHalf,
                            CGRectMake(0.0f, 4.0f, 480.0f, 873.0f));
}

@end
