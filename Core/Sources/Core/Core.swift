// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public protocol Networking: Sendable {
    func request(_ url: URL) async -> Result<Data, any Error>
}

public protocol Analytics: Sendable {
    func logEvent(name: String, parameters: [String: Any]?)
    func logScreenView(screenName: String, parameters: [String: Any]?)
}

public protocol Store {
    func save<T: Codable>(_ value: T, forKey key: String) throws
    func get<T: Codable>(_ type: T.Type, forKey key: String) -> T?
    func deleteValue(forKey key: String)
}

public final class Infrastructure: ObservableObject {
    public let networking: Networking
    public let analytics: Analytics
    public let store: Store
    
    public init(networking: Networking, analytics: Analytics, store: Store) {
        self.networking = networking
        self.analytics = analytics
        self.store = store
    }
}
