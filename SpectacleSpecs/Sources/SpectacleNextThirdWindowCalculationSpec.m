#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleNextThirdWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleNextThirdWindowCalculationSpec

- (void)testCalculateAWindowsCGRectInTheFirstHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(0.0f, 4.0f, 480.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheSecondHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 480.0f, 873.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(480.0f, 4.0f, 480.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheLastHorizontalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(480.0f, 4.0f, 480.0f, 873.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(960.0f, 4.0f, 480.0f, 873.0f));
}

- (void)testCalculateAWindowsCGRectInTheFirstVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(960.0f, 4.0f, 480.0f, 873.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(0.0f, 586.0f, 1440.0f, 291.0f));
}

- (void)testCalculateAWindowsCGRectInTheSecondVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 586.0f, 1440.0f, 291.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(0.0f, 295.0f, 1440.0f, 291.0f));
}

- (void)testCalculateAWindowsCGRectInTheLastVerticalThirdOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 295.0f, 1440.0f, 291.0f),
                            kSpectacleWindowActionNextThird,
                            CGRectMake(0.0f, 4.0f, 1440.0f, 291.0f));
}

@end
