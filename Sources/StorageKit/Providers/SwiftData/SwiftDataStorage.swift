//
//  SwiftDataStorage.swift
//  StorageKit
//
//  Created by Personal on 06/03/26.
//

import Foundation
import SwiftData

#if canImport(SwiftData)
@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
public final class SwiftDataStorage {
    
    public let container: ModelContainer
    public let context: ModelContext

    /// Initializes the SwiftData engine.
    /// - Parameters:
    ///   - models: The persistent models to include in the schema.
    ///   - isStoredInMemoryOnly: Use 'true' for unit testing or temporary caches.
    public init(models: [any PersistentModel.Type], isStoredInMemoryOnly: Bool = false) throws {
        let schema = Schema(models)
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: isStoredInMemoryOnly)
        
        self.container = try ModelContainer(for: schema, configurations: [config])
        self.context = ModelContext(container)
        self.context.autosaveEnabled = true
    }

    @MainActor
    public func insert<T: PersistentModel>(_ model: T) {
        context.insert(model)
    }

    @MainActor
    public func fetch<T: PersistentModel>(
        predicate: Predicate<T>? = nil,
        sortBy: [SortDescriptor<T>] = []
    ) throws -> [T] {
        let descriptor = FetchDescriptor<T>(predicate: predicate, sortBy: sortBy)
        return try context.fetch(descriptor)
    }

    @MainActor
    public func delete<T: PersistentModel>(_ model: T) {
        context.delete(model)
    }
    
    @MainActor
    public func deleteAll<T: PersistentModel>(modelType: T.Type) throws {
        try context.delete(model: T.self)
    }
}
#endif
/*
 how to use:
 
 // 1. Define your model in the App
 @Model class Task {
     var title: String
     init(title: String) { self.title = title }
 }

 // 2. Initialize the storage
 let storage = try? SwiftDataStorage(models: [Task.self])

 // 3. Use it!
 let newTask = Task(title: "Finish StorageKit")
 await storage?.insert(newTask)
 */
