//
//  FileStorage.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation

public final class FileStorage: StorageProvider {
    private let fileManager: FileManager
    private let folder: FileManager.SearchPathDirectory

    public init(
        fileManager: FileManager = .default,
        folder: FileManager.SearchPathDirectory = .documentDirectory
    ) {
        self.fileManager = fileManager
        self.folder = folder
    }

    private func getURL<T: Codable>(for key: StorageKey<T>) -> URL {
        let directory = fileManager.urls(for: folder, in: .userDomainMask).first!
        return directory.appendingPathComponent(key.name)
    }

    public func save<T: Codable>(_ value: T, for key: StorageKey<T>) throws {
        let url = getURL(for: key)
        do {
            let data = try JSONEncoder().encode(value)
            try data.write(to: url, options: .atomic)
        } catch {
            throw StorageError.writeFailed(error)
        }
    }

    public func fetch<T: Codable>(for key: StorageKey<T>) -> T? {
        let url = getURL(for: key)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }

    public func remove<T: Codable>(for key: StorageKey<T>) {
        let url = getURL(for: key)
        try? fileManager.removeItem(at: url)
    }

    public func clearAll() {
        let directory = fileManager.urls(for: folder, in: .userDomainMask).first!
        let files = try? fileManager.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: nil
        )
        files?.forEach { try? fileManager.removeItem(at: $0) }
    }
}
