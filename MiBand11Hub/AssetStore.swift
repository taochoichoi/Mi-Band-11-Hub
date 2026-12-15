import Foundation
import SwiftUI
import UniformTypeIdentifiers

struct BandAsset: Identifiable, Codable {
    var id: UUID = UUID()
    var name: String
    var fileName: String
    var kind: String
    var bytes: Int64
}

@MainActor
final class AssetStore: ObservableObject {
    @Published private(set) var assets: [BandAsset] = []
    private let folderName = "BandLibrary"

    init() { refresh() }

    private var folder: URL {
        let base = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let url = base.appendingPathComponent(folderName, isDirectory: true)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    func importFiles(_ urls: [URL]) {
        for source in urls {
            let access = source.startAccessingSecurityScopedResource()
            defer { if access { source.stopAccessingSecurityScopedResource() } }
            let ext = source.pathExtension.lowercased()
            guard ["bin", "face", "rpk"].contains(ext) else { continue }
            let destination = folder.appendingPathComponent(source.lastPathComponent)
            let unique = FileManager.default.fileExists(atPath: destination.path)
                ? folder.appendingPathComponent(UUID().uuidString + "-" + source.lastPathComponent)
                : destination
            do { try FileManager.default.copyItem(at: source, to: unique) } catch { continue }
        }
        refresh()
    }

    func refresh() {
        let urls = (try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: [.fileSizeKey])) ?? []
        assets = urls.map { url in
            let size = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
            return BandAsset(name: url.deletingPathExtension().lastPathComponent,
                             fileName: url.lastPathComponent,
                             kind: url.pathExtension.uppercased(),
                             bytes: Int64(size))
        }.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    func url(for asset: BandAsset) -> URL { folder.appendingPathComponent(asset.fileName) }
    func delete(_ asset: BandAsset) { try? FileManager.default.removeItem(at: url(for: asset)); refresh() }
}
