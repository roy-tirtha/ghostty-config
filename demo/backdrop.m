// A temporary, text-free background for viewing macOS window blur.
// It has no screen capture or terminal rendering code.
#import <Cocoa/Cocoa.h>

@interface Backdrop : NSView
@end

@implementation Backdrop
- (void)drawRect:(NSRect)dirty {
    NSArray *colors = @[
        [NSColor colorWithSRGBRed:0.05 green:0.11 blue:0.21 alpha:1],
        [NSColor colorWithSRGBRed:0.36 green:0.20 blue:0.92 alpha:1],
        [NSColor colorWithSRGBRed:0.14 green:0.78 blue:0.94 alpha:1]
    ];
    [colors[0] setFill];
    NSRectFill(self.bounds);
    for (int i = 0; i < 6; i++) {
        [colors[1 + i % 2] setFill];
        NSRect circle = NSMakeRect(120 + i * 240, 100 + i * 90, 380, 410);
        [[NSBezierPath bezierPathWithOvalInRect:circle] fill];
    }
}
- (void)mouseDown:(NSEvent *)event {
    [NSApp terminate:nil];
}
@end

int main(void) {
    @autoreleasepool {
        [NSApplication sharedApplication];
        NSWindow *window = [[NSWindow alloc] initWithContentRect:NSScreen.mainScreen.visibleFrame
            styleMask:NSWindowStyleMaskBorderless backing:NSBackingStoreBuffered defer:NO];
        window.contentView = [[Backdrop alloc] initWithFrame:window.contentView.bounds];
        [window orderFrontRegardless];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 60 * NSEC_PER_SEC),
                       dispatch_get_main_queue(), ^{ [NSApp terminate:nil]; });
        [NSApp run];
    }
}
