import Foundation

@MainActor
final class PokemonListViewModel: ObservableObject {
    @Published var items: [PokemonListItem] = []
    @Published var query: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let api: PokemonAPI
    private let pageSize = 20
    private var offset = 0
    private var canLoadMore = true

    init(api: PokemonAPI = PokemonAPI()) { self.api = api }

    func loadInitialIfNeeded() {
        guard items.isEmpty else { return }
        Task { await reload() }
    }

    func reload() async {
        offset = 0; canLoadMore = true; items.removeAll()
        await loadMore()
    }

    func loadMore() async {
        guard !isLoading, canLoadMore else { return }
        isLoading = true; defer { isLoading = false }
        do {
            let page = try await api.fetchPokemonPage(limit: pageSize, offset: offset)
            offset += pageSize
            canLoadMore = (page.next != nil)
            items.append(contentsOf: page.results)
            errorMessage = nil
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }

    func retry() { Task { await loadMore() } }

    var filteredItems: [PokemonListItem] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return items }
        return items.filter { $0.name.localizedCaseInsensitiveContains(q) }
    }
}
