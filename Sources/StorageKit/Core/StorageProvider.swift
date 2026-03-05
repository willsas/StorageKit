//
//  StorageProvider.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation

public protocol StorageProvider {
    /// Saves a Codable value using a type-safe key
    func save<T: Codable>(_ value: T, for key: StorageKey<T>) throws

    /// Fetches a Codable value for a type-safe key. Returns nil if not found.
    func fetch<T: Codable>(for key: StorageKey<T>) -> T?

    /// Removes a specific item
    func remove<T: Codable>(for key: StorageKey<T>)

    /// Wipes all data handled by this provider
    func clearAll()
}
