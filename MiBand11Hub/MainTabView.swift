import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DiscoverView().tabItem { Label("Discover", systemImage: "sparkles") }
            CatalogView(kind: .faces).tabItem { Label("Watch Faces", systemImage: "watchface.applewatch.case") }
            CatalogView(kind: .apps).tabItem { Label("Quick Apps", systemImage: "square.grid.2x2") }
            LibraryView().tabItem { Label("My Library", systemImage: "folder") }
            SettingsView().tabItem { Label("Settings", systemImage: "gearshape") }
        }
        .tint(.cyan)
        .preferredColorScheme(.dark)
    }
}

struct DiscoverView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("MI BAND 11 HUB").font(.caption.bold()).tracking(2).foregroundStyle(.cyan)
                        Text("Make your band yours.").font(.largeTitle.bold())
                        Text("Explore watch faces and mini apps for your Xiaomi Smart Band.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 12)
                    HStack(spacing: 12) {
                        FeatureCard(title: "Watch Faces", subtitle: "Browse & import", icon: "watchface.applewatch.case")
                        FeatureCard(title: "Quick Apps", subtitle: "Manage packages", icon: "square.grid.2x2")
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Device connection").font(.title2.bold())
                        Text("Bluetooth discovery is included as a starting point. Actual installation requires the Mi Band 11 transfer protocol and a compatible device session.")
                            .font(.subheadline).foregroundStyle(.secondary)
                        NavigationLink("Open device tools", destination: DeviceView())
                            .buttonStyle(.borderedProminent).tint(.cyan)
                    }
                    .padding().frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 18))
                }.padding()
            }
            .background(Color(red: 0.035, green: 0.05, blue: 0.09))
            .navigationTitle("Home")
        }
    }
}

struct FeatureCard: View {
    let title: String
    let subtitle: String
    let icon: String
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon).font(.system(size: 27)).foregroundStyle(.cyan)
            Text(title).font(.headline)
            Text(subtitle).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
        .padding()
        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 18))
    }
}
