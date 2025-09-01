import Foundation

@MainActor
final class PokemonDetailViewModel: ObservableObject {
    enum State { case idle, loading, loaded(PokemonDetail), failed(String) }
    @Published private(set) var state: State = .idle

    private let api: PokemonAPI
    private let idOrName: String

    init(idOrName: String, api: PokemonAPI = PokemonAPI()) {
        self.idOrName = idOrName
        self.api = api
    }

    func load() {
        state = .loading
        Task {
            do { state = .loaded(try await api.fetchPokemonDetail(idOrName: idOrName)) }
            catch {
                state = .failed((error as? LocalizedError)?.errorDescription ?? error.localizedDescription)
            }
        }
    }

    func retry() { load() }
}
