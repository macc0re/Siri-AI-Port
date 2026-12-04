import SwiftUI

struct SettingsView: View {
    var body: some View {
        List {
            Section("Siri AI Port") {
                LabeledContent("Version", value: "0.1.0 Foundation")
                LabeledContent("Minimum iOS", value: "27.0")
            }
            Section("AI") {
                Label("AI provider", systemImage: "sparkles")
                Text("No provider connected")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Text("Provider configuration will be added in the AI Engine phase.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Section("About") {
                Text("An independent Siri-inspired assistant interface.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}
