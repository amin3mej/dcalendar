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
