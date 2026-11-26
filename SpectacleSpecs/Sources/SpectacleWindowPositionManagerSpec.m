#import <OCHamcrest/OCHamcrest.h>
#import <OCMockito/OCMockito.h>
#import <XCTest/XCTest.h>

#import "SpectacleAccessibilityElement.h"
#import "SpectacleScreenDetectionResult.h"
#import "SpectacleScreenDetector.h"
#import "SpectacleWindowPositionCalculationResult.h"
#import "SpectacleWindowPositionCalculator.h"
#import "SpectacleWindowPositionManager.h"

// OCMockito records calls through message forwarding, which on arm64 corrupts the object argument that follows three
// CGRects passed by value. The calculator is therefore faked by hand instead of being mocked.
@interface SpectacleFakeWindowPositionCalculator : SpectacleWindowPositionCalculator

@property (nonatomic, strong) SpectacleWindowPositionCalculationResult *result;
@property (nonatomic, assign) NSUInteger numberOfCalculations;

@end

@implementation SpectacleFakeWindowPositionCalculator

- (SpectacleWindowPositionCalculationResult *)calculateWindowRect:(CGRect)windowRect
                                       visibleFrameOfSourceScreen:(CGRect)visibleFrameOfSourceScreen
                                  visibleFrameOfDestinationScreen:(CGRect)visibleFrameOfDestinationScreen
                                                           action:(SpectacleWindowAction *)action
{
  _numberOfCalculations++;
  return _result;
}

@end

@interface SpectacleWindowPositionManagerSpec : XCTestCase
@end

@implementation SpectacleWindowPositionManagerSpec
{
  CGRect _frameOfScreen;
  CGRect _visibleFrameOfScreen;
  CGRect _frontmostWindowRect;

  NSScreen *_mockMainScreen;
  SpectacleScreenDetector *_mockScreenDetector;
  SpectacleFakeWindowPositionCalculator *_fakeWindowPositionCalculator;
  NSWorkspace *_mockSharedWorkspace;
  NSRunningApplication *_mockFrontmostApplication;
  SpectacleWindowPositionManager *_windowPositionManager;
  SpectacleWindowPositionCalculationResult *_mockWindowPositionCalculationResult;
}

- (void)setUp
{
  [super setUp];
  _frameOfScreen = CGRectMake(0.0f, 0.0f, 1440.0f, 900.0f);
  _visibleFrameOfScreen = CGRectMake(0.0f, 4.0f, 1440.0f, 873.0f);
  _frontmostWindowRect = CGRectMake(165.0f, 245.0f, 564.0f, 384.0f);

  _mockMainScreen = mock([NSScreen class]);
  _mockScreenDetector = mock([SpectacleScreenDetector class]);
  _mockSharedWorkspace = mock([NSWorkspace class]);
  _mockFrontmostApplication = mock([NSRunningApplication class]);
  _mockWindowPositionCalculationResult = mock([SpectacleWindowPositionCalculationResult class]);

  [given([_mockMainScreen frame]) willReturnStruct:&_frameOfScreen objCType:@encode(NSRect)];
  [given([_mockMainScreen visibleFrame]) willReturnStruct:&_visibleFrameOfScreen objCType:@encode(NSRect)];

  _fakeWindowPositionCalculator = [[SpectacleFakeWindowPositionCalculator alloc] initWithErrorHandler:^(NSString *message) {}];
  _fakeWindowPositionCalculator.result = _mockWindowPositionCalculationResult;

  MKTOngoingStubbing *ongoingScreenDetectorStubbing =
    given([_mockScreenDetector screenWithAction:kSpectacleWindowActionNone
                         frontmostWindowElement:anything()
                                        screens:anything()
                                     mainScreen:anything()]);

  ongoingScreenDetectorStubbing = [ongoingScreenDetectorStubbing withMatcher:anything()
                                                                 forArgument:0];

  ongoingScreenDetectorStubbing = [ongoingScreenDetectorStubbing withMatcher:anything()
                                                                 forArgument:1];

  [ongoingScreenDetectorStubbing willReturn:[SpectacleScreenDetectionResult resultWithSourceScreen:_mockMainScreen
                                                                                 destinationScreen:_mockMainScreen]];

  [given([_mockFrontmostApplication bundleIdentifier]) willReturn:@"com.divisiblebyzero.SpectacleSpecs"];

  [given([_mockSharedWorkspace frontmostApplication]) willReturn:_mockFrontmostApplication];

  _windowPositionManager = [[SpectacleWindowPositionManager alloc] initWithScreenDetector:_mockScreenDetector
                                                                 windowPositionCalculator:_fakeWindowPositionCalculator
                                                                          sharedWorkspace:_mockSharedWorkspace
                                                                          failureFeedback:^() {}
                                                                              windowMover:nil];
}

- (void)testDoNothingIfTheFrontmostWindowIsASheet
{
  SpectacleAccessibilityElement *mockAccessibilityElemenet = mock([SpectacleAccessibilityElement class]);

  [given([mockAccessibilityElemenet rectOfElement]) willReturnStruct:&_frontmostWindowRect objCType:@encode(CGRect)];
  [given([mockAccessibilityElemenet isSheet]) willReturnBool:YES];

  [_windowPositionManager moveFrontmostWindowElement:mockAccessibilityElemenet
                                              action:kSpectacleWindowActionNone
                                             screens:@[_mockMainScreen]
                                          mainScreen:_mockMainScreen];

  [verify(mockAccessibilityElemenet) rectOfElement];
  [verify(mockAccessibilityElemenet) isSheet];
  [verifyCount(mockAccessibilityElemenet, never()) isSystemDialog];

  XCTAssertEqual(_fakeWindowPositionCalculator.numberOfCalculations, 0u);
}

- (void)testDoNothingIfTheFrontmostWindowIsASystemDialog
{
  SpectacleAccessibilityElement *mockAccessibilityElemenet = mock([SpectacleAccessibilityElement class]);

  [given([mockAccessibilityElemenet rectOfElement]) willReturnStruct:&_frontmostWindowRect objCType:@encode(CGRect)];
  [given([mockAccessibilityElemenet isSheet]) willReturnBool:NO];
  [given([mockAccessibilityElemenet isSystemDialog]) willReturnBool:YES];

  [_windowPositionManager moveFrontmostWindowElement:mockAccessibilityElemenet
                                              action:kSpectacleWindowActionNone
                                             screens:@[_mockMainScreen]
                                          mainScreen:_mockMainScreen];

  [verify(mockAccessibilityElemenet) rectOfElement];
  [verify(mockAccessibilityElemenet) isSheet];
  [verify(mockAccessibilityElemenet) isSystemDialog];

  XCTAssertEqual(_fakeWindowPositionCalculator.numberOfCalculations, 0u);
}

- (void)testDoNothingIfTheFrontmostWindowRectIsUnavailable
{
  SpectacleAccessibilityElement *mockAccessibilityElemenet = mock([SpectacleAccessibilityElement class]);

  [given([mockAccessibilityElemenet rectOfElement]) willReturnStruct:&CGRectNull objCType:@encode(CGRect)];
  [given([mockAccessibilityElemenet isSheet]) willReturnBool:NO];
  [given([mockAccessibilityElemenet isSystemDialog]) willReturnBool:YES];

  [_windowPositionManager moveFrontmostWindowElement:mockAccessibilityElemenet
                                              action:kSpectacleWindowActionNone
                                             screens:@[_mockMainScreen]
                                          mainScreen:_mockMainScreen];

  [verify(mockAccessibilityElemenet) rectOfElement];
  [verify(mockAccessibilityElemenet) isSheet];
  [verify(mockAccessibilityElemenet) isSystemDialog];

  XCTAssertEqual(_fakeWindowPositionCalculator.numberOfCalculations, 0u);
}

- (void)testDoNothingIfScreenDetectionFails
{
  SpectacleAccessibilityElement *mockAccessibilityElemenet = mock([SpectacleAccessibilityElement class]);

  [given([mockAccessibilityElemenet rectOfElement]) willReturnStruct:&_frontmostWindowRect
                                                            objCType:@encode(CGRect)];
  [given([mockAccessibilityElemenet isSheet]) willReturnBool:NO];
  [given([mockAccessibilityElemenet isSystemDialog]) willReturnBool:YES];

  [given([_mockScreenDetector screenWithAction:kSpectacleWindowActionCenter
                        frontmostWindowElement:anything()
                                       screens:anything()
                                    mainScreen:anything()]) willReturn:nil];

  [_windowPositionManager moveFrontmostWindowElement:mockAccessibilityElemenet
                                              action:kSpectacleWindowActionNone
                                             screens:@[_mockMainScreen]
                                          mainScreen:_mockMainScreen];

  [verify(mockAccessibilityElemenet) rectOfElement];
  [verify(mockAccessibilityElemenet) isSheet];
  [verify(mockAccessibilityElemenet) isSystemDialog];

  XCTAssertEqual(_fakeWindowPositionCalculator.numberOfCalculations, 0u);
}

- (void)testDoNothingIfTheWindowPositionCalculationReturnsTheSameResults
{
  SpectacleAccessibilityElement *mockAccessibilityElemenet = mock([SpectacleAccessibilityElement class]);

  [given([mockAccessibilityElemenet rectOfElement]) willReturnStruct:&_frontmostWindowRect objCType:@encode(CGRect)];
  [given([mockAccessibilityElemenet isSheet]) willReturnBool:NO];
  [given([mockAccessibilityElemenet isSystemDialog]) willReturnBool:NO];

  [given([_mockWindowPositionCalculationResult action]) willReturn:kSpectacleWindowActionCenter];

  CGRect flippedFrontmostWindowRect = _frontmostWindowRect;

  [given([_mockWindowPositionCalculationResult windowRect]) willReturnStruct:&flippedFrontmostWindowRect
                                                                    objCType:@encode(CGRect)];

  [_windowPositionManager moveFrontmostWindowElement:mockAccessibilityElemenet
                                              action:kSpectacleWindowActionCenter
                                             screens:@[_mockMainScreen]
                                          mainScreen:_mockMainScreen];

  [(SpectacleWindowPositionCalculationResult *)verify(_mockWindowPositionCalculationResult) action];
  [verify(_mockWindowPositionCalculationResult) windowRect];

  [[verifyCount(mockAccessibilityElemenet, never()) withMatcher:anything()] setRectOfElement:CGRectNull];
}

@end
