import Cocoa
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    var toggleItem: NSStatusItem!
    var separatorItem: NSStatusItem!
    
    var isCollapsed = true
    var autoHideTimer: Timer?
    var prefsWindowController: NSWindowController?

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        // 1. Create the toggle button
        toggleItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = toggleItem.button {
            if #available(macOS 11.0, *) {
                button.image = NSImage(systemSymbolName: "chevron.left", accessibilityDescription: "Expand")
            } else {
                button.title = "<"
            }
            button.action = #selector(toggleClicked(_:))
            button.target = self
            // Enable right-click support
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        }

        // 2. Create the separator
        // We do not use the standard .squareLength or fixed size initially, we'll set it in updateState
        separatorItem = NSStatusBar.system.statusItem(withLength: 10000)
        if let button = separatorItem.button {
            button.title = ""
            // Make the button entirely transparent to mouse events and drawing when we don't want to see it
            button.isTransparent = true
        }

        updateState()
    }

    @objc func toggleClicked(_ sender: NSStatusBarButton) {
        let event = NSApp.currentEvent
        let isRightClick = event?.type == .rightMouseUp || (event?.modifierFlags.contains(.control) ?? false)
        
        if isRightClick {
            showMenu()
        } else {
            isCollapsed.toggle()
            updateState()
        }
    }
    
    func showMenu() {
        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Preferences...", action: #selector(showPreferences), keyEquivalent: ","))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit DashBar", action: #selector(quitApp), keyEquivalent: "q"))
        
        toggleItem.menu = menu
        toggleItem.button?.performClick(nil)
        toggleItem.menu = nil
    }

    func updateState() {
        if isCollapsed {
            // Expand the separator length to push other items away
            separatorItem.length = 10000
            
            // Completely hide it
            separatorItem.button?.title = ""
            separatorItem.button?.image = nil
            separatorItem.button?.isTransparent = true
            
            if #available(macOS 11.0, *) {
                toggleItem.button?.image = NSImage(systemSymbolName: "chevron.left", accessibilityDescription: "Expand")
            } else {
                toggleItem.button?.title = "<"
            }
            
            stopAutoHideTimer()
        } else {
            // Make the separator as small as possible so it doesn't take up visual space
            // 1 pixel is the minimum required to still function as a drag boundary in macOS
            separatorItem.length = 1
            
            // When expanded, the separator should be invisible
            separatorItem.button?.isTransparent = true
            separatorItem.button?.title = ""
            separatorItem.button?.image = nil
            
            if #available(macOS 11.0, *) {
                toggleItem.button?.image = NSImage(systemSymbolName: "chevron.right", accessibilityDescription: "Collapse")
            } else {
                toggleItem.button?.title = ">"
            }
            
            startAutoHideTimer()
        }
    }
    
    func startAutoHideTimer() {
        stopAutoHideTimer()
        if PreferencesManager.shared.autoHideEnabled {
            let delay = PreferencesManager.shared.autoHideDelay
            autoHideTimer = Timer.scheduledTimer(withTimeInterval: delay, repeats: false) { [weak self] _ in
                self?.isCollapsed = true
                self?.updateState()
            }
        }
    }
    
    func stopAutoHideTimer() {
        autoHideTimer?.invalidate()
        autoHideTimer = nil
    }
    
    @objc func showPreferences() {
        if prefsWindowController == nil {
            let view = PreferencesView()
            let hostingController = NSHostingController(rootView: view)
            let window = NSWindow(contentViewController: hostingController)
            window.title = "DashBar Preferences"
            window.styleMask = [.titled, .closable, .miniaturizable]
            window.center()
            window.isReleasedWhenClosed = false
            prefsWindowController = NSWindowController(window: window)
        }
        
        NSApp.activate(ignoringOtherApps: true)
        prefsWindowController?.showWindow(nil)
        prefsWindowController?.window?.makeKeyAndOrderFront(nil)
    }
    
    @objc func quitApp() {
        NSApp.terminate(nil)
    }
}
