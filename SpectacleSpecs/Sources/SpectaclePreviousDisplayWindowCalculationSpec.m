#import "SpectacleWindowCalculationTestCase.h"

@interface SpectaclePreviousDisplayWindowCalculationSpec : SpectacleWindowCalculationTestCase
@end

@implementation SpectaclePreviousDisplayWindowCalculationSpec

- (void)setUp
{
  [super setUp];
  self.visibleFrameOfDestinationScreen = CGRectMake(1440.0f, 4.0f, 1440.0f, 873.0f);
}

- (void)testCalculateACenteredWindowsCGRectInThePreviousDisplay
{
  SpectacleAssertWindowRect(CGRectMake(165.0f, 245.0f, 564.0f, 384.0f),
                            kSpectacleWindowActionPreviousDisplay,
                            CGRectMake(1878.0f, 249.0f, 564.0f, 384.0f));
}

@end
