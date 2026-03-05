//
//  KeychainStorage.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation
import Security

public final class KeychainStorage: StorageProvider {
    private let service: String

    public init(service: String = Bundle.main.bundleIdentifier!) {
        self.service = service
    }

    public func save<T: Codable>(_ value: T, for key: StorageKey<T>) throws {
        let data = try JSONEncoder().encode(value)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key.name,
            kSecValueData as String: data,
        ]

        // Delete existing item before saving new one
        SecItemDelete(query as CFDictionary)

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw StorageError
                .writeFailed(NSError(domain: NSOSStatusErrorDomain, code: Int(status)))
        }
    }

    public func fetch<T: Codable>(for key: StorageKey<T>) -> T? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key.name,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]

        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)

        guard status == errSecSuccess, let data = dataTypeRef as? Data else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }

    public func remove<T: Codable>(for key: StorageKey<T>) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key.name,
        ]
        SecItemDelete(query as CFDictionary)
    }

    public func clearAll() {
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword]
        SecItemDelete(query as CFDictionary)
    }
}
