import SwiftUI

enum CatalogKind: Equatable { case faces, apps }

struct CatalogView: View {
    let kind: CatalogKind
    @State private var showingImporter = false
    @State private var search = ""
    @StateObject private var store = AssetStore()

    private var title: String { kind == .faces ? "Watch Faces" : "Quick Apps" }
    private var ext: String { kind == .faces ? "BIN / FACE" : "RPK" }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: kind == .faces ? "watchface.applewatch.case" : "square.grid.2x2")
                    .font(.system(size: 46)).foregroundStyle(.cyan).padding(.top, 30)
                Text("Your \(title) collection").font(.title2.bold())
                Text("Import compatible .\(kind == .faces ? "bin or .face" : "rpk") files to build your personal library.")
                    .multilineTextAlignment(.center).foregroundStyle(.secondary).padding(.horizontal)
                Button { showingImporter = true } label: {
                    Label("Import \(ext) files", systemImage: "square.and.arrow.down")
                        .frame(maxWidth: .infinity).padding(.vertical, 5)
                }.buttonStyle(.borderedProminent).tint(.cyan).padding(.horizontal)
                List(store.assets.filter { kind == .faces ? ["BIN", "FACE"].contains($0.kind) : $0.kind == "RPK" }) { item in
                    HStack {
                        Image(systemName: kind == .faces ? "watchface.applewatch.case" : "app")
                            .foregroundStyle(.cyan)
                        VStack(alignment: .leading) {
                            Text(item.name)
                            Text("\(item.kind) · \(ByteCountFormatter.string(fromByteCount: item.bytes, countStyle: .file))")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }.listRowBackground(Color.white.opacity(0.04))
                }.scrollContentBackground(.hidden)
            }
            .background(Color(red: 0.035, green: 0.05, blue: 0.09))
            .navigationTitle(title)
            .fileImporter(isPresented: $showingImporter,
                          allowedContentTypes: [.item], allowsMultipleSelection: true) { result in
                if case .success(let urls) = result { store.importFiles(urls) }
            }
        }
    }
}
