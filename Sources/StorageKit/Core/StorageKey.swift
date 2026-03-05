//
//  StorageKey.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation

/// A type-safe identifier for a storage item.
/// Value: The Codable type this key is allowed to store.
public struct StorageKey<Value: Codable> {
    public let name: String
    
    public init(_ name: String) {
        self.name = name
    }
}

// Example of how you will use this later in your App:
// extension StorageKey {
//     static var authToken: StorageKey<String> { .init("auth_token") }
//     static var userProfile: StorageKey<UserDTO> { .init("user_profile") }
// }
