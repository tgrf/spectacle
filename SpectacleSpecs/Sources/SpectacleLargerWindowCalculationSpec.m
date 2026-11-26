#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleLargerWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleLargerWindowCalculationSpec

- (void)testCalculateAWindowsLargerCGRectWhenCenteredInTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(360.0f, 222.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(345.0f, 207.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(345.0f, 207.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(330.0f, 192.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(330.0f, 192.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(315.0f, 177.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheTopEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(402.0f, 441.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(387.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(387.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(372.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(372.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(357.0f, 351.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheBottomEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(238.0f, 4.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(223.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(223.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(208.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(208.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(193.0f, 4.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheLeftEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 250.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 235.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 235.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 220.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 220.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 205.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheRightEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(720.0f, 303.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(690.0f, 288.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 288.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(660.0f, 273.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 273.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(630.0f, 258.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheTopAndLeftEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 441.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 351.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheTopAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(720.0f, 441.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(690.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(660.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(630.0f, 351.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheBottomAndLeftEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 3.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 4.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheBottomAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(720.0f, 4.0f, 720.0f, 436.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(690.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(660.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(630.0f, 4.0f, 810.0f, 526.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheTopAndBottomEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(344.0f, 4.0f, 720.0f, 873.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(329.0f, 4.0f, 750.0f, 873.0f));
  SpectacleAssertWindowRect(CGRectMake(329.0f, 4.0f, 750.0f, 873.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(314.0f, 4.0f, 780.0f, 873.0f));
  SpectacleAssertWindowRect(CGRectMake(314.0f, 4.0f, 780.0f, 873.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(299.0f, 4.0f, 810.0f, 873.0f));
}

- (void)testCalculateAWindowsLargerCGRectWhenAgainstTheLeftAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 285.0f, 1436.0f, 446.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 270.0f, 1440.0f, 476.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 270.0f, 1440.0f, 476.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 255.0f, 1440.0f, 506.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 255.0f, 1440.0f, 506.0f),
                            kSpectacleWindowActionLarger,
                            CGRectMake(0.0f, 240.0f, 1440.0f, 536.0f));
}

@end
