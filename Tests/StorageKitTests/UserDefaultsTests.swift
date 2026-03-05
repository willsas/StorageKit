//
//  UserDefaultsTests.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Testing
@testable import StorageKit

@Suite("UserDefaults Integration Tests")
struct UserDefaultsTests {
    
    @Test("UserDefaults saves and retrieves correctly")
    func testUserDefaults() {
        let storage = UserDefaultsStorage(suiteName: "TestCache")
        let key = StorageKey<Bool>("is_logged_in")
        
        try? storage.save(true, for: key)
        #expect(storage.fetch(for: key) == true)
        
        storage.remove(for: key)
        #expect(storage.fetch(for: key) == nil)
    }
}
