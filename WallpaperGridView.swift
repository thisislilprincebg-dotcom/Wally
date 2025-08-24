import SwiftUI

struct WallpaperGridView: View {
    @StateObject private var store = RemoteStore()
    @State private var selected: WallpaperCategory? = nil
    private let columns = [GridItem(.adaptive(minimum: 120), spacing: 12)]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(filtered) { item in
                        AsyncImage(url: item.previewURL) { phase in
                            switch phase {
                            case .success(let img):
                                img.resizable().scaledToFill().frame(height: 180).clipped()
                            default:
                                Rectangle().overlay { ProgressView() }.frame(height: 180)
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding()
            }
            .navigationTitle("Wallify")
            .task { await store.load() }
        }
    }

    private var filtered: [Wallpaper] {
        guard let selected else { return store.items }
        return store.items.filter { $0.category == selected }
    }
}
