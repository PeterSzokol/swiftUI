//
//  Mocks.swift
//  LocationFeature
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import Core
import Foundation

#if DEBUG
public enum GenericError: Error {
    case unknown
}

public final class MockNetworking: Networking {
    let response: Result<Data, any Error>
    
    public init(response: Result<Data, any Error> = .success(Data())) {
        //.failure(GenericError.unknown)
        self.response = response
    }
    
    public func request(_ url: URL) async -> Result<Data, any Error> {
        return response
    }
}

public final class MockAnalytics: Analytics {
    public init () {}
    
    public func logEvent(name: String, parameters: [String: Any]?) {
        let paramString = formatParameters(parameters)
        print("Logged Event - Name: \(name), Parameters: \(paramString)")
    }
    
    public func logScreenView(screenName: String, parameters: [String: Any]?) {
        let paramString = formatParameters(parameters)
        print("Logged Screen View - Name: \(screenName), Parameters: \(paramString)")
    }

    private func formatParameters(_ parameters: [String: Any]?) -> String {
        guard let parameters = parameters else { return "None" }
        return parameters.map { "\($0.key): \($0.value)" }
            .joined(separator: ", ")
    }
}

public final class MockStore: Store {
    public init () {}
    
    public func save<T: Codable>(_ value: T, forKey key: String) throws {
        
    }
    
    public func get<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        return nil
    }
    
    public func deleteValue(forKey key: String) {
        
    }
}
#endif
