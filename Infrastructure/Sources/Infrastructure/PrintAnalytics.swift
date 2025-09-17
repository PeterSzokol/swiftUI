//
//  PrintAnalytics.swift
//  Infrastructure
//
//  Created by Peter Karoly Szokol on 2025. 09. 16..
//

import Foundation
import Core

public final class PrintAnalytics: Analytics {
    
    public init() {}
    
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
