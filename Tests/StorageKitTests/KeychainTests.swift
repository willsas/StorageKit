//import Testing
//import Foundation
//import Combine
//@testable import StorageKit
//
///// We use a 'final class' here so we can use 'deinit' for teardown.
///// Swift Testing creates a NEW instance of this class for every @Test function.
//@Suite("Keychain Integration Tests")
//final class KeychainTests {
//    
//    private let storage: KeychainStorage
//    private let testService = "com.freelance.storagekit.tests"
//    
//    // Mock Model for testing Codable support in Keychain
//    struct AuthSession: Codable, Equatable {
//        let token: String
//        let userId: Int
//    }
//
//    init() {
//        // Setup: Initialize storage with a dedicated test service name
//        self.storage = KeychainStorage(service: testService)
//        
//        // Ensure a clean state before the test starts
//        storage.clearAll()
//    }
//    
//    deinit {
//        // Teardown: Wipe the keychain after each test finishes
//        storage.clearAll()
//    }
//
//    @Test("Verify saving and fetching a String from Keychain")
//    func testSensitiveStringSave() throws {
//        let key = StorageKey<String>("user_password")
//        let secret = "SuperSecret123!"
//        
//        // 1. Save
//        try storage.save(secret, for: key)
//        
//        // 2. Fetch
//        let fetchedValue = storage.fetch(for: key)
//        
//        // 3. Assert
//        #expect(fetchedValue == secret, "The fetched secret should match the saved secret.")
//    }
//
//    @Test("Verify saving a complex Codable object in Keychain")
//    func testComplexObjectSave() throws {
//        let key = StorageKey<AuthSession>("current_session")
//        let session = AuthSession(token: "abc-xyz-789", userId: 42)
//        
//        // 1. Save
//        try storage.save(session, for: key)
//        
//        // 2. Fetch
//        let fetchedSession = storage.fetch(for: key)
//        
//        // 3. Assert
//        #expect(fetchedSession == session)
//        #expect(fetchedSession?.token == "abc-xyz-789")
//    }
//
//    @Test("Verify removing an item from Keychain")
//    func testRemoveItem() throws {
//        let key = StorageKey<String>("temporary_token")
//        
//        try storage.save("to-be-deleted", for: key)
//        storage.remove(for: key)
//        
//        let fetched = storage.fetch(for: key)
//        #expect(fetched == nil, "The item should be nil after removal.")
//    }
//
//    @Test("Verify updating an existing key replaces the old value")
//    func testUpdateValue() throws {
//        let key = StorageKey<String>("api_key")
//        
//        try storage.save("old_key", for: key)
//        try storage.save("new_key", for: key) // This triggers the SecItemDelete/Add flow
//        
//        let fetched = storage.fetch(for: key)
//        #expect(fetched == "new_key")
//    }
//}
