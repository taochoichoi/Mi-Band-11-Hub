import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Device") { LabeledContent("Target", value: "Xiaomi Smart Band 11") }
                Section("App") {
                    LabeledContent("Language", value: "English")
                    LabeledContent("Theme", value: "Dark")
                    LabeledContent("Version", value: "0.1 Prototype")
                }
                Section("About") {
                    Text("Independent companion-app prototype. Not affiliated with Xiaomi or the original BandPort app.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.035, green: 0.05, blue: 0.09))
            .navigationTitle("Settings")
        }
    }
}
