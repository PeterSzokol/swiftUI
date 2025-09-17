//
//  AppData.swift
//  SwiftUIApp
//
//  Created by Peter Karoly Szokol on 2025. 09. 05..
//

public struct TabBarItem: Codable {
    public let title: String
    public let iconName: String
}

public struct ExampleContent: Codable {
    public let navigationTitle: String
    public let text: String
    public let buttons: [ButtonText]
    
    public init(navigationTitle: String, text: String, buttons: [ButtonText] = []) {
        self.navigationTitle = navigationTitle
        self.text = text
        self.buttons = buttons
    }
}

public struct ButtonText: Codable {
    public let text: String
    
    public init(_ text: String) {
        self.text = text
    }
}

public struct ExampleDetail: Codable {
    public let title: String
    
    public init(_ title: String) {
        self.title = title
    }
}

public struct AppData: Codable {
    public let tabBarItems: [TabBarItem]
    public let content: ExampleContent
    public let details: [ExampleDetail]
}
