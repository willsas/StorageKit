//
//  SwiftDataTests.swift
//  StorageKit
//
//  Created by Personal on 06/03/26.
//
//import Testing
//import Foundation
//
//#if canImport(SwiftData)
//import SwiftData
//@testable import StorageKit
//
//@Suite("SwiftData Integration Tests")
//final class SwiftDataTests {
//    
//    // Internal test model
//    @Model
//    final class TestTask {
//        var title: String
//        var timestamp: Date
//        
//        init(title: String) {
//            self.title = title
//            self.timestamp = Date()
//        }
//    }
//
//    private var sut: SwiftDataStorage!
//
//    init() throws {
//        // Setup in-memory database for testing
//        sut = try SwiftDataStorage(models: [TestTask.self], isStoredInMemoryOnly: true)
//    }
//
//    @Test("Verify that objects can be persisted and retrieved")
//    @MainActor
//    func testPersistenceFlow() throws {
//        // Arrange
//        let taskName = "Master SwiftData"
//        let task = TestTask(title: taskName)
//        
//        // Act
//        sut.insert(task)
//        
//        // Assert
//        let results: [TestTask] = try sut.fetch()
//        #expect(results.count == 1)
//        #expect(results.first?.title == taskName)
//    }
//
//    @Test("Verify that predicates filter results correctly")
//    @MainActor
//    func testFiltering() throws {
//        // Arrange
//        sut.insert(TestTask(title: "Apple"))
//        sut.insert(TestTask(title: "Banana"))
//        
//        // Act
//        let predicate = #Predicate<TestTask> { $0.title == "Apple" }
//        let results = try sut.fetch(predicate: predicate)
//        
//        // Assert
//        #expect(results.count == 1)
//        #expect(results.first?.title == "Apple")
//    }
//}
//#endif
