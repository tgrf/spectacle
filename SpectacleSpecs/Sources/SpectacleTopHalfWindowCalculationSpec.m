#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleTopHalfWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleTopHalfWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheTopHalfOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionTopHalf,
                            CGRectMake(0.0f, 441.0f, 1440.0f, 436.0f));
}

- (void)testCalculateAWindowsCGRectInTheTopTwoThirdsOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 441.0f, 1440.0f, 436.0f),
                            kSpectacleWindowActionTopHalf,
                            CGRectMake(0.0f, 295.0f, 1440.0f, 582.0f));
}

- (void)testCalculateAWindowsCGRectInTheTopOneThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 295.0f, 1440.0f, 582.0f),
                            kSpectacleWindowActionTopHalf,
                            CGRectMake(0.0f, 586.0f, 1440.0f, 291.0f));
}

@end
