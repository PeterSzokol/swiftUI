// The Swift Programming Language
// https://docs.swift.org/swift-book

import Core
import Foundation

public final class DummyNetworking: Networking {
    let jsonData = """
    {
      "tabBarItems": [
        {
          "title": "Home",
          "iconName": "house"
        },
        {
          "title": "Search",
          "iconName": "magnifyingglass"
        }
      ],
      "content": {
        "navigationTitle": "Welcome",
        "text": "This is the content screen.",
        "buttons": [
          {
            "text": "Go to Detail 1"
          },
          {
            "text": "Location setting"
          }
        ]
      },
      "details": [
        {
          "title": "Detail Screen 1"
        },
        {
          "title": "Detail Screen 2"
        }
      ]
    }
    """.data(using: .utf8)!
    
    public init() {}
    
    public func request(_ url: URL) async -> Result<Data, any Error> {
        await try? Task.sleep(for: .milliseconds(1200))
        return .success(jsonData)
    }
}
