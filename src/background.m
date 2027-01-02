#import <AppKit/AppKit.h>
#import <ServiceManagement/ServiceManagement.h>
#import <UserNotifications/UserNotifications.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

extern uint64_t blood_ui_post_event(uint64_t host, uint64_t kind, uint64_t mods, int64_t a, int64_t b);

@interface DcalendarMac : NSObject <UNUserNotificationCenterDelegate>
@property uint64_t window;
@property int32_t launch;
@property int32_t allowed;
@property BOOL leaving;
@property NSStatusItem *item;
@property NSMenu *menu;
@property NSString *icon;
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
- (void)didWake:(NSNotification *)note { [self tell:@"woke"]; }
- (void)didLeave:(NSNotification *)note {
    self.leaving = NO;
    [self wake];
}
- (void)askAgain:(NSNotification *)note {
    [UNUserNotificationCenter.currentNotificationCenter getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings *now) {
        int32_t allowed = now.authorizationStatus == UNAuthorizationStatusNotDetermined ? 0 : now.authorizationStatus == UNAuthorizationStatusDenied || now.alertStyle == UNAlertStyleNone ? 1 : 2;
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
    [NSWorkspace.sharedWorkspace.notificationCenter addObserver:mac() selector:@selector(didWake:) name:NSWorkspaceDidWakeNotification object:nil];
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

static NSImage *dot(NSInteger dark, NSInteger light) {
    return [NSImage imageWithSize:NSMakeSize(8, 8) flipped:NO drawingHandler:^BOOL(NSRect place) {
        NSAppearanceName look = [NSAppearance.currentDrawingAppearance bestMatchFromAppearancesWithNames:@[NSAppearanceNameAqua, NSAppearanceNameDarkAqua]];
        NSInteger rgb = [look isEqualToString:NSAppearanceNameAqua] ? light : dark;
        [[NSColor colorWithSRGBRed:((rgb >> 16) & 255) / 255.0 green:((rgb >> 8) & 255) / 255.0 blue:(rgb & 255) / 255.0 alpha:1] setFill];
        [[NSBezierPath bezierPathWithOvalInRect:place] fill];
        return YES;
    }];
}

static NSAttributedString *timed_title(NSString *time, NSString *title, CGFloat column) {
    NSMutableParagraphStyle *lines = [NSMutableParagraphStyle new];
    lines.tabStops = @[[[NSTextTab alloc] initWithTextAlignment:NSTextAlignmentRight location:column options:@{}], [[NSTextTab alloc] initWithTextAlignment:NSTextAlignmentLeft location:column + 8 options:@{}]];
    NSMutableAttributedString *all = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"\t%@\t%@", time, title] attributes:@{NSFontAttributeName: [NSFont menuFontOfSize:0], NSParagraphStyleAttributeName: lines}];
    [all addAttributes:@{NSFontAttributeName: [NSFont monospacedDigitSystemFontOfSize:NSFont.systemFontSize weight:NSFontWeightRegular], NSForegroundColorAttributeName: NSColor.secondaryLabelColor} range:NSMakeRange(0, time.length + 1)];
    return all;
}

static NSMenuItem *menu_row(NSArray<NSString *> *part, CGFloat column) {
    NSString *kind = part[0];
    if ([kind isEqualToString:@"-"]) return NSMenuItem.separatorItem;
    if ([kind isEqualToString:@"section"]) return [NSMenuItem sectionHeaderWithTitle:part[1]];
    NSMenuItem *item = [NSMenuItem new];
    item.title = part[1];
    if ([kind isEqualToString:@"quiet"]) { item.enabled = NO; return item; }
    item.target = mac();
    item.action = @selector(pick:);
    item.tag = part[1].integerValue;
    NSString *badge = part.lastObject;
    if ([kind isEqualToString:@"item"]) {
        item.title = part[2];
        item.keyEquivalent = part[3];
        return item;
    }
    if ([kind isEqualToString:@"join"]) {
        item.title = part[2];
        item.attributedTitle = [[NSAttributedString alloc] initWithString:part[2] attributes:@{NSFontAttributeName: [NSFont systemFontOfSize:NSFont.systemFontSize weight:NSFontWeightSemibold]}];
        item.image = [NSImage imageWithSystemSymbolName:@"video.fill" accessibilityDescription:nil];
    } else {
        item.title = [NSString stringWithFormat:@"%@ %@", part[4], part[5]];
        item.attributedTitle = timed_title(part[4], part[5], column);
        item.image = dot(part[2].integerValue, part[3].integerValue);
    }
    if ([item respondsToSelector:NSSelectorFromString(@"setPreferredImageVisibility:")]) [item setValue:@1 forKey:@"preferredImageVisibility"];
    if (badge.length) item.badge = [[NSMenuItemBadge alloc] initWithString:badge];
    return item;
}

static NSMenu *menu_of(NSString *rows) {
    NSMenu *menu = [NSMenu new];
    menu.autoenablesItems = NO;
    NSMutableArray<NSArray<NSString *> *> *all = [NSMutableArray new];
    CGFloat column = 38;
    for (NSString *row in [rows componentsSeparatedByString:@"\n"]) {
        NSArray<NSString *> *part = [row componentsSeparatedByString:@"\t"];
        [all addObject:part];
        if ([part[0] isEqualToString:@"event"] && part.count == 7) column = MAX(column, ceil([part[4] sizeWithAttributes:@{NSFontAttributeName: [NSFont monospacedDigitSystemFontOfSize:NSFont.systemFontSize weight:NSFontWeightRegular]}].width));
    }
    NSDictionary<NSString *, NSNumber *> *sizes = @{@"-": @1, @"section": @2, @"quiet": @2, @"item": @4, @"join": @4, @"event": @7};
    for (NSArray<NSString *> *part in all) if (sizes[part[0]].unsignedIntegerValue == part.count) [menu addItem:menu_row(part, column)];
    return menu;
}

void dcalendar_bar_show(const uint8_t *icon, size_t icon_len, const uint8_t *title, size_t title_len, const uint8_t *rows, size_t rows_len, int32_t on_screen) {
    @autoreleasepool {
        DcalendarMac *me = mac();
        me.menu = menu_of(text_of(rows, rows_len));
        if (!on_screen) return;
        if (!me.item) {
            me.item = [NSStatusBar.systemStatusBar statusItemWithLength:NSVariableStatusItemLength];
            me.item.button.imagePosition = NSImageLeading;
            me.item.button.font = [NSFont monospacedDigitSystemFontOfSize:0 weight:NSFontWeightRegular];
            me.icon = @"";
        }
        NSString *name = text_of(icon, icon_len);
        if (![me.icon isEqualToString:name]) {
            NSImage *image = [NSImage imageWithSystemSymbolName:name accessibilityDescription:@"Dcalendar"] ?: [NSImage imageWithSystemSymbolName:@"calendar" accessibilityDescription:@"Dcalendar"];
            image.template = YES;
            me.item.button.image = image;
            me.icon = name;
        }
        NSString *words = text_of(title, title_len);
        me.item.button.title = words.length ? [@" " stringByAppendingString:words] : @"";
        me.item.menu = me.menu;
    }
}

void dcalendar_bar_hide(void) {
    DcalendarMac *me = mac();
    me.menu = nil;
    if (me.item) [NSStatusBar.systemStatusBar removeStatusItem:me.item];
    me.item = nil;
}

void dcalendar_mac_post(const uint8_t *name, size_t name_len, const uint8_t *title, size_t title_len, const uint8_t *text, size_t text_len, int32_t joins, int32_t sound) {
    NSString *what = text_of(name, name_len);
    UNMutableNotificationContent *note = [UNMutableNotificationContent new];
    note.title = text_of(title, title_len);
    note.body = text_of(text, text_len);
    if (sound) note.sound = UNNotificationSound.defaultSound;
    if (joins) note.categoryIdentifier = @"call";
    [UNUserNotificationCenter.currentNotificationCenter addNotificationRequest:[UNNotificationRequest requestWithIdentifier:what content:note trigger:nil] withCompletionHandler:^(NSError *error) {
        if (error) [mac() tell:[@"failed " stringByAppendingString:what]];
    }];
}

void dcalendar_mac_take_back(const uint8_t *name, size_t name_len) {
    [UNUserNotificationCenter.currentNotificationCenter removeDeliveredNotificationsWithIdentifiers:@[text_of(name, name_len)]];
}

int32_t dcalendar_mac_allowed(void) { return mac().allowed; }

void dcalendar_mac_look_again(void) { [mac() askAgain:nil]; }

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

static BOOL is_json(NSURL *file) { return file.isFileURL && [file.pathExtension.lowercaseString isEqualToString:@"json"]; }

static void tell_file(NSURL *file) { [mac() tell:[@"file " stringByAppendingString:file.path]]; }

@interface DcalendarDrop : NSView
@end

@implementation DcalendarDrop
- (NSView *)hitTest:(NSPoint)point { return nil; }
- (NSURL *)fileIn:(id<NSDraggingInfo>)drag {
    NSArray<NSURL *> *files = [drag.draggingPasteboard readObjectsForClasses:@[NSURL.class] options:@{NSPasteboardURLReadingFileURLsOnlyKey: @YES}];
    return files.count == 1 && is_json(files[0]) ? files[0] : nil;
}
- (NSDragOperation)draggingEntered:(id<NSDraggingInfo>)drag { return [self fileIn:drag] ? NSDragOperationCopy : NSDragOperationNone; }
- (BOOL)performDragOperation:(id<NSDraggingInfo>)drag {
    NSURL *file = [self fileIn:drag];
    if (file) tell_file(file);
    return file != nil;
}
@end

void dcalendar_mac_take_files(int32_t on) {
    static DcalendarDrop *drop;
    if (!on) { [drop removeFromSuperview]; drop = nil; return; }
    NSView *all = main_window().contentView;
    if (!all || drop.superview == all) return;
    drop = [[DcalendarDrop alloc] initWithFrame:all.bounds];
    drop.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    [drop registerForDraggedTypes:@[NSPasteboardTypeFileURL]];
    [all addSubview:drop];
}

void dcalendar_mac_choose_file(void) {
    NSWindow *window = main_window();
    if (!window || window.attachedSheet) return;
    NSOpenPanel *panel = [NSOpenPanel openPanel];
    panel.allowedContentTypes = @[UTTypeJSON];
    panel.message = @"Choose the google-client.json from your own Google project.";
    [panel beginSheetModalForWindow:window completionHandler:^(NSModalResponse answer) { if (answer == NSModalResponseOK && panel.URL) tell_file(panel.URL); }];
}
