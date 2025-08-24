import Foundation

enum MediaKind: String, Codable { case image, livePhoto, video }

struct Wallpaper: Identifiable, Codable, Hashable {
    let id: String
    let title: String
    let category: WallpaperCategory
    let kind: MediaKind
    let previewURL: URL
    let contentURL: URL
    let credit: String?
    let licenseURL: URL?
}
