#import <AppKit/AppKit.h>

void dcalendar_menu_fake(void) {
    if (NSApplication.sharedApplication.mainMenu) return;
    NSMenu *bar = [NSMenu new];
    NSMenu *app = [[NSMenu alloc] initWithTitle:@"Dcalendar"];
    [app addItemWithTitle:@"Hide Dcalendar" action:@selector(hide:) keyEquivalent:@"h"];
    [bar addItem:[NSMenuItem new]];
    bar.itemArray.firstObject.submenu = app;
    NSApp.mainMenu = bar;
}

void dcalendar_menu_pick(int32_t item) {
    [NSApp.mainMenu.itemArray.firstObject.submenu performActionForItemAtIndex:item];
}

void dcalendar_menu_press(void) {
    NSEvent *key = [NSEvent keyEventWithType:NSEventTypeKeyDown location:NSZeroPoint modifierFlags:NSEventModifierFlagCommand timestamp:0 windowNumber:0 context:nil characters:@"," charactersIgnoringModifiers:@"," isARepeat:NO keyCode:43];
    [NSApp.mainMenu.itemArray.firstObject.submenu performKeyEquivalent:key];
}

extern NSMenu *dcalendar_bar_menu(void);

static NSString *plain_title(NSMenuItem *item) { return [[item.title stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet] stringByReplacingOccurrencesOfString:@"\t" withString:@" "]; }

uint64_t dcalendar_bar_read(uint8_t *out, size_t cap) {
    NSMutableArray<NSString *> *rows = [NSMutableArray new];
    for (NSMenuItem *item in dcalendar_bar_menu().itemArray) {
        NSString *text = item.separatorItem ? @"-" : item.sectionHeader ? [NSString stringWithFormat:@"[%@]", item.title] : item.enabled ? plain_title(item) : [@"(off) " stringByAppendingString:item.title];
        [rows addObject:item.badge ? [NSString stringWithFormat:@"%@ (%@)", text, item.badge.stringValue] : text];
    }
    NSData *all = [[rows componentsJoinedByString:@"\n"] dataUsingEncoding:NSUTF8StringEncoding];
    if (all.length > cap) return 0;
    memcpy(out, all.bytes, all.length);
    return all.length;
}

void dcalendar_bar_pick(const uint8_t *title, size_t len) {
    NSMenu *menu = dcalendar_bar_menu();
    NSString *wanted = [[NSString alloc] initWithBytes:title length:len encoding:NSUTF8StringEncoding];
    for (NSMenuItem *item in menu.itemArray) if ([plain_title(item) isEqualToString:wanted]) { [menu performActionForItemAtIndex:[menu indexOfItem:item]]; return; }
}
