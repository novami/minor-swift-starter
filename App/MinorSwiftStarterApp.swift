import MinorUpdater
import SwiftUI

@main
struct MinorSwiftStarterApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @State private var updater = Updater()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                    updater.presentNotices(labels: UpdateNoticeLabels(
                        installedTitle: "The app was updated",
                        installedText: { "Updated from version \($0) to \($1) and restarted." },
                        failedTitle: "The update failed",
                        failedText: { version, reason in
                            reason.map { "Version \(version) could not be installed. \($0)" }
                                ?? "The app restarted, but version \(version) was not installed."
                        },
                        whatsNew: "What’s New",
                        releasePage: "Open Release Page"))
                    updater.startAutomaticChecks()
                }
        }
        .commands {
            CommandGroup(after: .appInfo) {
                Button("Check for Updates…") {
                    Task { await updater.checkForUpdates() }
                }
                .disabled(!updater.isAvailable)
            }
        }

        Settings {
            SettingsView(updater: updater)
        }
    }
}
