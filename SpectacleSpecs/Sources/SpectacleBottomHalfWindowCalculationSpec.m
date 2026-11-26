#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleBottomHalfWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleBottomHalfWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheBottomHalfOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionBottomHalf,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheBottomTwoThirdsOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 1440.0f, 436.0f),
                            kSpectacleWindowActionBottomHalf,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 582.0f));
}

- (void)testCalculateAWindowsCGRectInTheBottomOneThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 1440.0f, 582.0f),
                            kSpectacleWindowActionBottomHalf,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 291.0f));
}

@end
