import MinorUpdater
import SwiftUI

struct UpdateSettingsView: View {
    let updater: Updater

    var body: some View {
        Form {
            UpdatesSection(updater: updater)
        }
        .formStyle(.grouped)
    }
}
