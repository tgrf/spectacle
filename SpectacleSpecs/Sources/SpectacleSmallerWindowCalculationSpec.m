#import "SpectacleWindowCalculationTestCase.h"

@interface SpectacleSmallerWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectacleSmallerWindowCalculationSpec

- (void)testCalculateAWindowsSmallerCGRectWhenCenteredInTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(315.0f, 177.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(330.0f, 192.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(330.0f, 192.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(345.0f, 207.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(345.0f, 207.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(360.0f, 222.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheTopEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(357.0f, 351.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(372.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(372.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(387.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(387.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(402.0f, 441.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheBottomEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(193.0f, 4.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(208.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(208.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(223.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(223.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(238.0f, 4.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheLeftEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 205.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 220.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 220.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 235.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 235.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 250.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheRightEdgeOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(630.0f, 258.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(660.0f, 273.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 273.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(690.0f, 288.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 288.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(720.0f, 303.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheTopAndLeftEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 351.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 441.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheTopAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(630.0f, 351.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(660.0f, 381.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 381.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(690.0f, 411.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 411.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(720.0f, 441.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheBottomAndLeftEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 4.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheBottomAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(630.0f, 4.0f, 810.0f, 526.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(660.0f, 4.0f, 780.0f, 496.0f));
  SpectacleAssertWindowRect(CGRectMake(660.0f, 4.0f, 780.0f, 496.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(690.0f, 4.0f, 750.0f, 466.0f));
  SpectacleAssertWindowRect(CGRectMake(690.0f, 4.0f, 750.0f, 466.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(720.0f, 4.0f, 720.0f, 436.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheTopAndBottomEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(299.0f, 4.0f, 810.0f, 873.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(314.0f, 4.0f, 780.0f, 873.0f));
  SpectacleAssertWindowRect(CGRectMake(314.0f, 4.0f, 780.0f, 873.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(329.0f, 4.0f, 750.0f, 873.0f));
  SpectacleAssertWindowRect(CGRectMake(329.0f, 4.0f, 750.0f, 873.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(344.0f, 4.0f, 720.0f, 873.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstTheLeftAndRightEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 240.0f, 1440.0f, 536.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 255.0f, 1440.0f, 506.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 255.0f, 1440.0f, 506.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 270.0f, 1440.0f, 476.0f));
  SpectacleAssertWindowRect(CGRectMake(0.0f, 270.0f, 1440.0f, 476.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(0.0f, 285.0f, 1440.0f, 446.0f));
}

- (void)testCalculateAWindowsSmallerCGRectWhenAgainstAllEdgesOfTheScreen
{
  SpectacleAssertWindowRect(CGRectMake(0.0f, 4.0f, 1440.0f, 873.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(15.0f, 19.0f, 1410.0f, 843.0f));
  SpectacleAssertWindowRect(CGRectMake(15.0f, 19.0f, 1410.0f, 843.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(30.0f, 34.0f, 1380.0f, 813.0f));
  SpectacleAssertWindowRect(CGRectMake(30.0f, 34.0f, 1380.0f, 813.0f),
                            kSpectacleWindowActionSmaller,
                            CGRectMake(45.0f, 49.0f, 1350.0f, 783.0f));
}

@end
