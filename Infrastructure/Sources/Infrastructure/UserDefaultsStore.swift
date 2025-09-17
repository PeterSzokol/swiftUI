//
//  UserDefaultsStorage.swift
//  Infrastructure
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import Foundation
import Core

public final class UserDefaultsStore: Store {
    
    private let userDefaults: UserDefaults
    
    public init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    public func save<T: Codable>(_ value: T, forKey key: String) throws {
        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(value)
            userDefaults.set(data, forKey: key)
        } catch {
            throw error
        }
    }
    
    public func get<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = userDefaults.data(forKey: key) else { return nil }
        let decoder = JSONDecoder()
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Decoding error: \(error.localizedDescription)")
            return nil
        }
    }
    
    public func deleteValue(forKey key: String) {
        userDefaults.removeObject(forKey: key)
    }
}
