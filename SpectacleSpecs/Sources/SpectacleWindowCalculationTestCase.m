#import "SpectacleWindowCalculationTestCase.h"

#import "SpectacleWindowPositionCalculationResult.h"
#import "SpectacleWindowPositionCalculator.h"

@implementation SpectacleWindowCalculationTestCase
{
  SpectacleWindowPositionCalculator *_windowPositionCalculator;
}

- (void)setUp
{
  [super setUp];
  _visibleFrameOfSourceScreen = CGRectMake(0.0f, 4.0f, 1440.0f, 873.0f);
  _visibleFrameOfDestinationScreen = CGRectMake(0.0f, 4.0f, 1440.0f, 873.0f);
  __weak typeof(self) weakSelf = self;
  _windowPositionCalculator = [[SpectacleWindowPositionCalculator alloc] initWithErrorHandler:^(NSString *message) {
    [weakSelf recordIssue:[[XCTIssue alloc] initWithType:XCTIssueTypeAssertionFailure compactDescription:message]];
  }];
}

- (CGRect)calculateWindowRect:(CGRect)windowRect action:(SpectacleWindowAction *)action
{
  return [_windowPositionCalculator calculateWindowRect:windowRect
                             visibleFrameOfSourceScreen:_visibleFrameOfSourceScreen
                        visibleFrameOfDestinationScreen:_visibleFrameOfDestinationScreen
                                                 action:action].windowRect;
}

@end
