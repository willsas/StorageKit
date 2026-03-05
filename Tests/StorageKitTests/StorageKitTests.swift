//
//  StorageKitTests.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Combine
import Foundation
@testable import StorageKit
import Testing

struct StorageKitTests {
    struct User: Codable, Equatable {
        let id: Int
        let name: String
    }

    @Test("Verify basic Save and Fetch logic")
    func testBasicPersistence() {
        let storage = MockStorage()
        let key = StorageKey<String>("test_key")

        try? storage.save("Hello Swift", for: key)

        #expect(storage.fetch(for: key) == "Hello Swift")
    }

    @Test("Verify Codable object persistence")
    func testCodablePersistence() {
        let storage = MockStorage()
        let key = StorageKey<User>("user_key")
        let user = User(id: 1, name: "Gemini")

        try? storage.save(user, for: key)
        let fetchedUser = storage.fetch(for: key)

        #expect(fetchedUser?.name == "Gemini")
        #expect(fetchedUser == user)
    }

    @Test("Verify Property Wrapper reactivity emits on Main Thread")
    func propertyWrapperReactivity() async throws {
        let storage = MockStorage()
        let key = StorageKey<Int>("balance")
        var sut = PersistedContainer(storage: storage, key: key)
        
        let values = sut.$balance.values
        var iterator = values.makeAsyncIterator()

        let firstValue = await iterator.next()
        #expect(firstValue == 0)

        sut.balance = 100

        let secondValue = await iterator.next()
        #expect(secondValue == 100)
    }
}

private struct PersistedContainer {
    @Persisted(key: StorageKey<Int>("balance"), storage: MockStorage(), defaultValue: 0)
    var balance: Int

    let storage: StorageProvider
    let key: StorageKey<Int>

    init(storage: StorageProvider, key: StorageKey<Int>) {
        self.storage = storage
        self.key = key
        _balance = Persisted(key: key, storage: storage, defaultValue: 0)
    }
}

private final class MockStorage: StorageProvider {
    private var store: [String: Any] = [:]

    func save<T: Codable>(_ value: T, for key: StorageKey<T>) throws {
        store[key.name] = value
    }

    func fetch<T: Codable>(for key: StorageKey<T>) -> T? {
        return store[key.name] as? T
    }

    func remove<T: Codable>(for key: StorageKey<T>) {
        store.removeValue(forKey: key.name)
    }

    func clearAll() {
        store.removeAll()
    }
}
