import Foundation

enum NetworkError: LocalizedError {
    case invalidResponse
    case http(Int)
    case decoding(Error)

    var errorDescription: String? {
        switch self {
        case .invalidResponse: return "Geçersiz yanıt."
        case .http(let code):  return "Sunucu hatası (\(code))."
        case .decoding(let e): return "Veri çözümlenemedi: \(e.localizedDescription)"
        }
    }
}

protocol NetworkClient {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

final class URLSessionNetworkClient: NetworkClient {
    private let session: URLSession

    init(session: URLSession = URLSessionNetworkClient.makeSession()) {
        self.session = session
    }

    static func makeSession() -> URLSession {
        let config = URLSessionConfiguration.default
        config.requestCachePolicy = .useProtocolCachePolicy
        config.urlCache = URLCache(
            memoryCapacity: 50 * 1024 * 1024,
            diskCapacity: 200 * 1024 * 1024
        )
        return URLSession(configuration: config)
    }

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
        guard (200..<300).contains(http.statusCode) else { throw NetworkError.http(http.statusCode) }
        return (data, response)
    }
}
