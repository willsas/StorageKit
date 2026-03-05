//
//  Persisted.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Combine
import Foundation

@propertyWrapper
public struct Persisted<T: Codable> {
    private let key: StorageKey<T>
    private let storage: StorageProvider
    private let defaultValue: T

    private let subject: CurrentValueSubject<T, Never>
    
    public var wrappedValue: T {
        get { storage.fetch(for: key) ?? defaultValue }
        set {
            try? storage.save(newValue, for: key)
            subject.send(newValue)
        }
    }

    public var projectedValue: AnyPublisher<T, Never> {
        subject
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    public init(key: StorageKey<T>, storage: StorageProvider, defaultValue: T) {
        self.key = key
        self.storage = storage
        self.defaultValue = defaultValue

        let initialValue = storage.fetch(for: key) ?? defaultValue
        subject = CurrentValueSubject<T, Never>(initialValue)
    }
}
