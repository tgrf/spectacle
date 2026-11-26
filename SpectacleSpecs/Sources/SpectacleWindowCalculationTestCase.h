#import <Cocoa/Cocoa.h>
#import <XCTest/XCTest.h>

#import "SpectacleWindowAction.h"

// A macro rather than a method so that failures are reported on the line of the calling test.
#define SpectacleAssertWindowRect(rect, windowAction, expectedRect) \
  XCTAssertEqualObjects([NSValue valueWithRect:[self calculateWindowRect:(rect) action:(windowAction)]], \
                        [NSValue valueWithRect:(expectedRect)])

@interface SpectacleWindowCalculationTestCase : XCTestCase

@property (nonatomic, assign) CGRect visibleFrameOfSourceScreen;
@property (nonatomic, assign) CGRect visibleFrameOfDestinationScreen;

- (CGRect)calculateWindowRect:(CGRect)windowRect action:(SpectacleWindowAction *)action;

@end
