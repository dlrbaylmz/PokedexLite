import Foundation

final class PokemonAPI {
    private let baseURL = URL(string: "https://pokeapi.co/api/v2/")!
    private let client: NetworkClient
    private let decoder: JSONDecoder

    init(client: NetworkClient = URLSessionNetworkClient()) {
        self.client = client
        self.decoder = JSONDecoder()
        self.decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    func fetchPokemonDetail(idOrName: String) async throws -> PokemonDetail {
        let url = baseURL.appendingPathComponent("pokemon/\(idOrName.lowercased())")
        var req = URLRequest(url: url)
        req.httpMethod = "GET"
        let (data, _) = try await client.data(for: req)
        do { return try decoder.decode(PokemonDetail.self, from: data) }
        catch { throw NetworkError.decoding(error) }
    }
    func fetchPokemonPage(limit: Int, offset: Int) async throws -> PokemonListResponse {
        var comps = URLComponents(url: baseURL.appendingPathComponent("pokemon"), resolvingAgainstBaseURL: false)!
        comps.queryItems = [.init(name: "limit", value: String(limit)), .init(name: "offset", value: String(offset))]
        let url = comps.url!; var req = URLRequest(url: url); req.httpMethod = "GET"

        let key = url.absoluteString
        if let cached = await ResponseCache.shared.get(for: key) {
            return try decoder.decode(PokemonListResponse.self, from: cached)
        }
        let (data, _) = try await client.data(for: req)
        await ResponseCache.shared.set(data, for: key)
        return try decoder.decode(PokemonListResponse.self, from: data)
    }
    
    
   
}
