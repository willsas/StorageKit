//
//  StorageError.swift
//  StorageKit
//
//  Created by Personal on 05/03/26.
//

import Foundation

public enum StorageError: Error, LocalizedError {
    case notFound
    case encodingFailed(Error)
    case decodingFailed(Error)
    case accessDenied
    case writeFailed(Error)
    case unknown(Error)

    public var errorDescription: String? {
        switch self {
        case .notFound: return "The requested item was not found in storage."
        case .encodingFailed: return "Failed to encode the object for storage."
        case .decodingFailed: return "Failed to read the object from storage."
        case .accessDenied: return "Security permissions denied access to this storage."
        case let .writeFailed(error): return "Disk write failed: \(error.localizedDescription)"
        case let .unknown(error): return error.localizedDescription
        }
    }
}
