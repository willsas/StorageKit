//
//  UserDefaultsStorage.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation

public final class UserDefaultsStorage: StorageProvider {
    private let defaults: UserDefaults

    /// Allows for custom suite names (useful for App Groups/Widgets)
    public init(suiteName: String? = nil) {
        defaults = UserDefaults(suiteName: suiteName) ?? .standard
    }

    public func save<T: Codable>(_ value: T, for key: StorageKey<T>) throws {
        do {
            let data = try JSONEncoder().encode(value)
            defaults.set(data, forKey: key.name)
        } catch {
            throw StorageError.encodingFailed(error)
        }
    }

    public func fetch<T: Codable>(for key: StorageKey<T>) -> T? {
        guard let data = defaults.data(forKey: key.name) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }

    public func remove<T: Codable>(for key: StorageKey<T>) {
        defaults.removeObject(forKey: key.name)
    }

    public func clearAll() {
        // Warning: This clears the entire UserDefaults suite
        let dictionary = defaults.dictionaryRepresentation()
        dictionary.keys.forEach { defaults.removeObject(forKey: $0) }
    }
}
