import SwiftUI

struct LibraryView: View {
    @StateObject private var store = AssetStore()
    var body: some View {
        NavigationStack {
            List {
                if store.assets.isEmpty {
                    ContentUnavailableView("Library is empty", systemImage: "folder",
                        description: Text("Import BIN, FACE or RPK files from the Watch Faces or Quick Apps tabs."))
                }
                ForEach(store.assets) { asset in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(asset.name)
                            Text("\(asset.kind) · \(ByteCountFormatter.string(fromByteCount: asset.bytes, countStyle: .file))")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        ShareLink(item: store.url(for: asset)) { Image(systemName: "square.and.arrow.up") }
                    }.swipeActions {
                        Button(role: .destructive) { store.delete(asset) } label: { Label("Delete", systemImage: "trash") }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.035, green: 0.05, blue: 0.09))
            .navigationTitle("My Library")
        }
    }
}
