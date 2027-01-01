#import <AppKit/AppKit.h>

extern uint64_t blood_ui_post_event(uint64_t host, uint64_t kind, uint64_t mods, int64_t a, int64_t b);

@interface DcalendarMenu : NSObject
@property uint64_t window;
@property BOOL asked;
@end

@implementation DcalendarMenu
- (void)checkForUpdates:(id)sender {
    self.asked = YES;
    blood_ui_post_event(self.window, 1, 0, 0, 0);
}
- (void)openSettings:(id)sender {
    blood_ui_post_event(self.window, 7, 1, ',', 0);
}
@end

static DcalendarMenu *menu;

void dcalendar_menu_watch(uint64_t window) {
    if (!menu) {
        NSMenu *app = NSApp.mainMenu.itemArray.firstObject.submenu;
        if (!app) return;
        menu = [DcalendarMenu new];
        NSMenu *services = [[NSMenu alloc] initWithTitle:@"Services"];
        [app insertItemWithTitle:@"About Dcalendar" action:@selector(orderFrontStandardAboutPanel:) keyEquivalent:@"" atIndex:0].target = NSApp;
        [app insertItemWithTitle:@"Check for Updates…" action:@selector(checkForUpdates:) keyEquivalent:@"" atIndex:1].target = menu;
        [app insertItem:NSMenuItem.separatorItem atIndex:2];
        [app insertItemWithTitle:@"Settings…" action:@selector(openSettings:) keyEquivalent:@"," atIndex:3].target = menu;
        [app insertItem:NSMenuItem.separatorItem atIndex:4];
        [app insertItemWithTitle:@"Services" action:nil keyEquivalent:@"" atIndex:5].submenu = services;
        [app insertItem:NSMenuItem.separatorItem atIndex:6];
        NSApp.servicesMenu = services;
    }
    menu.window = window;
}

int32_t dcalendar_menu_check_asked(void) {
    BOOL asked = menu.asked;
    menu.asked = NO;
    return asked;
}
