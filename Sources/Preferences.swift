import SwiftUI
import ServiceManagement

class PreferencesManager: ObservableObject {
    static let shared = PreferencesManager()
    
    @AppStorage("autoHideEnabled") var autoHideEnabled = false
    @AppStorage("autoHideDelay") var autoHideDelay: Double = 10.0
    
    @Published var launchAtLogin: Bool = false
    
    init() {
        if #available(macOS 13.0, *) {
            launchAtLogin = SMAppService.mainApp.status == .enabled
        }
    }
    
    func toggleLaunchAtLogin() {
        if #available(macOS 13.0, *) {
            do {
                if launchAtLogin {
                    try SMAppService.mainApp.register()
                } else {
                    try SMAppService.mainApp.unregister()
                }
            } catch {
                print("Failed to toggle launch at login: \(error)")
            }
        }
    }
}

struct PreferencesView: View {
    @ObservedObject var prefs = PreferencesManager.shared
    
    var body: some View {
        VStack(spacing: 0) {
            // Header Area
            VStack(spacing: 12) {
                Image(systemSymbolName: "menubar.rectangle")
                    .font(.system(size: 50, weight: .light))
                    .foregroundColor(.accentColor)
                    .padding(.top, 30)
                
                Text("DashBar")
                    .font(.system(size: 28, weight: .bold))
                
                Text("Version 1.0")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, 20)
            
            Divider()
            
            // Settings Area
            VStack(alignment: .leading, spacing: 16) {
                Text("General Settings")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                VStack(alignment: .leading, spacing: 16) {
                    if #available(macOS 13.0, *) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Launch at login")
                                    .font(.system(size: 14, weight: .medium))
                                Text("Automatically start DashBar when you log in")
                                    .font(.system(size: 12))
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Toggle("", isOn: $prefs.launchAtLogin)
                                .toggleStyle(.switch)
                                .labelsHidden()
                                .onChange(of: prefs.launchAtLogin) { _ in
                                    prefs.toggleLaunchAtLogin()
                                }
                        }
                        Divider()
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Auto-hide icons")
                                    .font(.system(size: 14, weight: .medium))
                                Text("Automatically collapse the menu bar after a delay")
                                    .font(.system(size: 12))
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Toggle("", isOn: $prefs.autoHideEnabled)
                                .toggleStyle(.switch)
                                .labelsHidden()
                        }
                        
                        if prefs.autoHideEnabled {
                            HStack {
                                Text("Delay:")
                                    .font(.system(size: 12))
                                    .foregroundColor(.secondary)
                                Slider(value: $prefs.autoHideDelay, in: 3...60, step: 1)
                                Text("\(Int(prefs.autoHideDelay))s")
                                    .font(.system(size: 12, design: .monospaced))
                                    .frame(width: 35, alignment: .trailing)
                            }
                            .padding(.top, 4)
                        }
                    }
                }
                .padding(16)
                .background(Color(NSColor.controlBackgroundColor))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
                )
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .frame(width: 450, height: 480)
        .background(Color(NSColor.windowBackgroundColor))
    }
}

// Helper to use SF Symbols in Image
extension Image {
    init(systemSymbolName: String) {
        if #available(macOS 11.0, *) {
            self.init(nsImage: NSImage(systemSymbolName: systemSymbolName, accessibilityDescription: nil)!)
        } else {
            self.init(nsImage: NSImage())
        }
    }
}
