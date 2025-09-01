import Foundation

actor ResponseCache {
    static let shared = ResponseCache()
    private var store: [String: (data: Data, expiry: Date)] = [:]
    private let ttl: TimeInterval = 5 * 60 // 5 dakika

    func get(for key: String) -> Data? {
        if let entry = store[key], entry.expiry > Date() { return entry.data }
        store.removeValue(forKey: key); return nil
    }

    func set(_ data: Data, for key: String) {
        store[key] = (data, Date().addingTimeInterval(ttl))
    }
}
