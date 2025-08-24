import Foundation

final class RemoteStore: ObservableObject {
    @Published var items: [Wallpaper] = []
    @Published var errorMessage: String?

    func load() async {
        do {
            let url = Bundle.main.url(forResource: "wallpapers", withExtension: "json")!
            let data = try Data(contentsOf: url)
            let loaded = try JSONDecoder().decode([Wallpaper].self, from: data)
            await MainActor.run { self.items = loaded }
        } catch {
            await MainActor.run { self.errorMessage = error.localizedDescription }
        }
    }
}
