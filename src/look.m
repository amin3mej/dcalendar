#import <AppKit/AppKit.h>

extern uint64_t blood_ui_post_event(uint64_t host, uint64_t kind, uint64_t mods, int64_t a, int64_t b);

@interface DcalendarLook : NSObject
@property uint64_t window;
@end

@implementation DcalendarLook
- (void)observeValueForKeyPath:(NSString *)path ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
    blood_ui_post_event(self.window, 1, 0, 0, 0);
}
@end

int32_t dcalendar_look_light(void) {
    NSAppearanceName name = [NSApplication.sharedApplication.effectiveAppearance bestMatchFromAppearancesWithNames:@[NSAppearanceNameAqua, NSAppearanceNameDarkAqua]];
    return [name isEqualToString:NSAppearanceNameAqua];
}

int32_t dcalendar_look_return(void) { return CGEventSourceKeyState(kCGEventSourceStateCombinedSessionState, 36) || CGEventSourceKeyState(kCGEventSourceStateCombinedSessionState, 76); }

int32_t dcalendar_look_command(void) { return (NSEvent.modifierFlags & NSEventModifierFlagCommand) != 0; }

int32_t dcalendar_look_twelve(void) { return [[NSDateFormatter dateFormatFromTemplate:@"j" options:0 locale:NSLocale.autoupdatingCurrentLocale] containsString:@"a"]; }

void dcalendar_look_watch(uint64_t window) {
    static DcalendarLook *look;
    if (!look) {
        look = [DcalendarLook new];
        [NSApplication.sharedApplication addObserver:look forKeyPath:@"effectiveAppearance" options:0 context:NULL];
    }
    look.window = window;
}

void dcalendar_look_force(int32_t light) {
    NSApplication.sharedApplication.appearance = [NSAppearance appearanceNamed:light ? NSAppearanceNameAqua : NSAppearanceNameDarkAqua];
}
