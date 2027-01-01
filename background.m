#import <AppKit/AppKit.h>
#import <ServiceManagement/ServiceManagement.h>
#import <UserNotifications/UserNotifications.h>

extern uint64_t blood_ui_post_event(uint64_t host, uint64_t kind, uint64_t mods, int64_t a, int64_t b);

@interface DcalendarMac : NSObject <UNUserNotificationCenterDelegate>
@property uint64_t window;
@property int32_t launch;
@property int32_t allowed;
@property BOOL leaving;
@property NSStatusItem *item;
@property NSMenu *menu;
@property NSMutableArray<NSString *> *news;
@property id<NSObject> activity;
@end

static NSString *text_of(const uint8_t *bytes, size_t len) {
    return [[NSString alloc] initWithBytes:bytes length:len encoding:NSUTF8StringEncoding] ?: @"";
}

static NSWindow *main_window(void) {
    for (NSWindow *w in NSApp.windows) if ((w.styleMask & NSWindowStyleMaskTitled) && (w.visible || w.miniaturized)) return w;
    return nil;
}

@implementation DcalendarMac
- (void)wake { blood_ui_post_event(self.window, 1, 0, 0, 0); }
- (void)tell:(NSString *)what {
    @synchronized(self.news) { [self.news addObject:what]; }
    [self wake];
}
- (void)pick:(NSMenuItem *)row { [self tell:[NSString stringWithFormat:@"row %ld", (long)row.tag]]; }
- (void)reopen:(NSAppleEventDescriptor *)event withReplyEvent:(NSAppleEventDescriptor *)reply { [self tell:@"open"]; }
- (void)didLaunch:(NSNotification *)note {
    NSAppleEventManager *events = NSAppleEventManager.sharedAppleEventManager;
    self.launch = [events.currentAppleEvent paramDescriptorForKeyword:keyAEPropData].enumCodeValue == keyAELaunchedAsLogInItem ? 2 : 1;
    [events setEventHandler:self andSelector:@selector(reopen:withReplyEvent:) forEventClass:kCoreEventClass andEventID:kAEReopenApplication];
    [self wake];
}
- (void)didLeave:(NSNotification *)note {
    self.leaving = NO;
    [self wake];
}
- (void)askAgain:(NSNotification *)note {
    [UNUserNotificationCenter.currentNotificationCenter getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings *now) {
        int32_t allowed = now.authorizationStatus == UNAuthorizationStatusNotDetermined ? 0 : now.authorizationStatus == UNAuthorizationStatusDenied ? 1 : 2;
        if (allowed == self.allowed) return;
        self.allowed = allowed;
        [self wake];
    }];
}
- (void)userNotificationCenter:(UNUserNotificationCenter *)center willPresentNotification:(UNNotification *)note withCompletionHandler:(void (^)(UNNotificationPresentationOptions))done {
    done(UNNotificationPresentationOptionBanner | UNNotificationPresentationOptionList | UNNotificationPresentationOptionSound);
}
- (void)userNotificationCenter:(UNUserNotificationCenter *)center didReceiveNotificationResponse:(UNNotificationResponse *)response withCompletionHandler:(void (^)(void))done {
    NSString *what = [response.actionIdentifier isEqualToString:@"join"] ? @"join" : [response.actionIdentifier isEqualToString:UNNotificationDefaultActionIdentifier] ? @"read" : nil;
    if (what) [self tell:[NSString stringWithFormat:@"%@ %@", what, response.notification.request.identifier]];
    done();
}
@end

static DcalendarMac *mac(void) {
    static DcalendarMac *only;
    if (!only) {
        only = [DcalendarMac new];
        only.news = [NSMutableArray new];
    }
    return only;
}

void dcalendar_mac_start(void) {
    NSNotificationCenter *notes = NSNotificationCenter.defaultCenter;
    [notes addObserver:mac() selector:@selector(didLaunch:) name:NSApplicationDidFinishLaunchingNotification object:nil];
    [notes addObserver:mac() selector:@selector(askAgain:) name:NSApplicationDidBecomeActiveNotification object:nil];
    [notes addObserver:mac() selector:@selector(didLeave:) name:NSWindowDidExitFullScreenNotification object:nil];
    [NSWorkspace.sharedWorkspace.notificationCenter addObserver:mac() selector:@selector(wake) name:NSWorkspaceDidWakeNotification object:nil];
    UNUserNotificationCenter *center = UNUserNotificationCenter.currentNotificationCenter;
    UNNotificationAction *join = [UNNotificationAction actionWithIdentifier:@"join" title:@"Join" options:UNNotificationActionOptionNone];
    center.delegate = mac();
    [center setNotificationCategories:[NSSet setWithObject:[UNNotificationCategory categoryWithIdentifier:@"call" actions:@[join] intentIdentifiers:@[] options:UNNotificationCategoryOptionNone]]];
    [mac() askAgain:nil];
}

int32_t dcalendar_mac_launch(void) { return mac().launch; }

uint64_t dcalendar_mac_next(uint64_t window, uint8_t *out, size_t cap) {
    DcalendarMac *me = mac();
    me.window = window;
    NSData *first = nil;
    @synchronized(me.news) {
        if (me.news.count == 0) return 0;
        first = [me.news.firstObject dataUsingEncoding:NSUTF8StringEncoding];
        [me.news removeObjectAtIndex:0];
    }
    if (first.length > cap) return 0;
    memcpy(out, first.bytes, first.length);
    return first.length;
}

NSMenu *dcalendar_bar_menu(void) { return mac().menu; }

void dcalendar_bar_show(const uint8_t *title, size_t title_len, const uint8_t *rows, size_t rows_len, int32_t on_screen) {
    DcalendarMac *me = mac();
    NSMenu *menu = [NSMenu new];
    menu.autoenablesItems = NO;
    for (NSString *row in [text_of(rows, rows_len) componentsSeparatedByString:@"\n"]) {
        if ([row isEqualToString:@"-"]) { [menu addItem:NSMenuItem.separatorItem]; continue; }
        NSRange space = [row rangeOfString:@" "];
        if (space.location == NSNotFound) continue;
        NSMenuItem *item = [menu addItemWithTitle:[row substringFromIndex:space.location + 1] action:@selector(pick:) keyEquivalent:@""];
        item.target = me;
        item.tag = [row substringToIndex:space.location].integerValue;
        item.enabled = item.tag >= 0;
    }
    me.menu = menu;
    if (!on_screen) return;
    if (!me.item) {
        me.item = [NSStatusBar.systemStatusBar statusItemWithLength:NSVariableStatusItemLength];
        me.item.button.image = [NSImage imageWithSystemSymbolName:@"calendar" accessibilityDescription:@"Dcalendar"];
        me.item.button.imagePosition = NSImageLeading;
    }
    me.item.button.title = text_of(title, title_len);
    me.item.menu = menu;
}

void dcalendar_bar_hide(void) {
    DcalendarMac *me = mac();
    me.menu = nil;
    if (me.item) [NSStatusBar.systemStatusBar removeStatusItem:me.item];
    me.item = nil;
}

void dcalendar_mac_post(const uint8_t *name, size_t name_len, const uint8_t *title, size_t title_len, const uint8_t *text, size_t text_len, int32_t joins) {
    UNMutableNotificationContent *note = [UNMutableNotificationContent new];
    note.title = text_of(title, title_len);
    note.body = text_of(text, text_len);
    note.sound = UNNotificationSound.defaultSound;
    if (joins) note.categoryIdentifier = @"call";
    [UNUserNotificationCenter.currentNotificationCenter addNotificationRequest:[UNNotificationRequest requestWithIdentifier:text_of(name, name_len) content:note trigger:nil] withCompletionHandler:nil];
}

void dcalendar_mac_take_back(const uint8_t *name, size_t name_len) {
    [UNUserNotificationCenter.currentNotificationCenter removeDeliveredNotificationsWithIdentifiers:@[text_of(name, name_len)]];
}

int32_t dcalendar_mac_allowed(void) { return mac().allowed; }

void dcalendar_mac_ask(void) {
    [UNUserNotificationCenter.currentNotificationCenter requestAuthorizationWithOptions:UNAuthorizationOptionAlert | UNAuthorizationOptionSound completionHandler:^(BOOL granted, NSError *error) { [mac() askAgain:nil]; }];
}

int32_t dcalendar_mac_login(void) { return (int32_t)SMAppService.mainAppService.status; }

void dcalendar_mac_set_login(int32_t on) {
    NSError *error = nil;
    BOOL ok = on ? [SMAppService.mainAppService registerAndReturnError:&error] : [SMAppService.mainAppService unregisterAndReturnError:&error];
    if (!ok) NSLog(@"Dcalendar could not change Open at login: %@", error);
}

void dcalendar_mac_system_settings(int32_t login) {
    if (login) [SMAppService openSystemSettingsLoginItems];
    else [NSWorkspace.sharedWorkspace openURL:[NSURL URLWithString:@"x-apple.systempreferences:com.apple.Notifications-Settings.extension"]];
}

void dcalendar_mac_to_front(void) {
    NSWindow *window = main_window();
    if (window.miniaturized) [window deminiaturize:nil];
    [window makeKeyAndOrderFront:nil];
    [NSApp activateIgnoringOtherApps:YES];
}

int32_t dcalendar_mac_leaves_full_screen(void) {
    DcalendarMac *me = mac();
    NSWindow *window = main_window();
    if (!me.leaving && (window.styleMask & NSWindowStyleMaskFullScreen)) {
        me.leaving = YES;
        [window toggleFullScreen:nil];
    }
    return me.leaving;
}

void dcalendar_mac_stay_awake(int32_t on) {
    DcalendarMac *me = mac();
    if (on && !me.activity) me.activity = [NSProcessInfo.processInfo beginActivityWithOptions:NSActivityUserInitiatedAllowingIdleSystemSleep reason:@"Reminders and the next event"];
    if (!on && me.activity) { [NSProcessInfo.processInfo endActivity:me.activity]; me.activity = nil; }
}
