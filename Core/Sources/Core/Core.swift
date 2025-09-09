// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public protocol Networking {
    func request(_ url: URL) async -> Result<Data, any Error>
}
