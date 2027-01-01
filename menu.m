#import <AppKit/AppKit.h>

extern uint64_t blood_ui_post_event(uint64_t host, uint64_t kind, uint64_t mods, int64_t a, int64_t b);

@interface DcalendarMenu : NSObject
@property uint64_t window;
@end

@implementation DcalendarMenu
- (void)openSettings:(id)sender {
    blood_ui_post_event(self.window, 7, 1, ',', 0);
}
@end

void dcalendar_menu_watch(uint64_t window) {
    static DcalendarMenu *menu;
    if (!menu) {
        NSMenu *app = NSApp.mainMenu.itemArray.firstObject.submenu;
        if (!app) return;
        menu = [DcalendarMenu new];
        [app insertItemWithTitle:@"Settings…" action:@selector(openSettings:) keyEquivalent:@"," atIndex:0].target = menu;
        [app insertItem:NSMenuItem.separatorItem atIndex:1];
    }
    menu.window = window;
}
