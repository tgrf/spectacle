#import "SpectacleWindowCalculationTestCase.h"

@interface SpectaclePreviousThirdWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectaclePreviousThirdWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheFirstHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(0.0f, 4.0f, 480.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheLastVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 480.0f, 873.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 291.0f));
}

- (void)testCalculateAWindowsCGRectInTheSecondVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 1440.0f, 291.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(0.0f, 295.0f, 1440.0f, 291.0f));
}

- (void)testCalculateAWindowsCGRectInTheFirstVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 295.0f, 1440.0f, 291.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(0.0f, 586.0f, 1440.0f, 291.0f));
}

- (void)testCalculateAWindowsCGRectInTheLastHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 586.0f, 1440.0f, 291.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(960.0f, 4.0f, 480.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheSecondHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(960.0f, 4.0f, 480.0f, 873.0f),
                            kSpectacleWindowActionPreviousThird,
                            CGRectMake(480.0f, 4.0f, 480.0f, 873.0f));
}

@end
