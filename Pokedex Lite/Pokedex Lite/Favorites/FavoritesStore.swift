import Foundation

@MainActor
final class FavoritesStore: ObservableObject {
    @Published private(set) var favorites: Set<Int> = []

    private let key = "favoritePokemonIDs"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        load()
    }

    private func load() {
        if let saved = defaults.array(forKey: key) as? [Int] {
            favorites = Set(saved)
        }
    }

    private func save() {
        defaults.set(Array(favorites), forKey: key)
    }

    func isFavorite(id: Int) -> Bool {
        favorites.contains(id)
    }

    func toggle(id: Int) {
        if favorites.contains(id) {
            favorites.remove(id)
        } else {
            favorites.insert(id)
        }
        save()
    }
}
