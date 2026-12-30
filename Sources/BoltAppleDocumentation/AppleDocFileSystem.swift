//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Compression
import Foundation

public struct AppleDocFileSystem {

  public enum CompressionAlgorithm {
    case uncompressed
    case lzfse
    case brotli
  }

  public enum Error: LocalizedError {

    case dataFileloadFailed(path: String, underlyingError: Swift.Error)
    case decompressFailed(underlyingError: Swift.Error)
    case invalidDataRange

    public var errorDescription: String? {
      switch self {
      case let .dataFileloadFailed(path, underlyingError):
        return "Failed to load documentation data file at path: \(path), error: \(underlyingError.localizedDescription)"
      case let .decompressFailed(underlyingError):
        return "Failed to decompress documentation data: \(underlyingError.localizedDescription)"
      case .invalidDataRange:
        return "Invalid data range: offset and length exceed data bounds."
      }
    }

  }

  public static func documentationData(
    forData data: Data,
    offset: Int,
    length: Int,
    compressionAlgorithm: CompressionAlgorithm
  ) throws -> Data {
    let data = try documentationRawData(forData: data, compressionAlgorithm: compressionAlgorithm)
    guard offset >= 0, length >= 0, length <= data.count - offset else {
      throw Error.invalidDataRange
    }
    return data[offset..<offset + length]
  }

  public static func documentationData(
    forRootPath rootPath: String,
    fileID: Int,
    offset: Int,
    length: Int,
    compressionAlgorithm: CompressionAlgorithm
  ) throws -> Data {
    let filePath = (rootPath as NSString).appendingPathComponent("fs/\(fileID)")
    let data: Data
    do {
      data = try Data(contentsOf: URL(filePath: filePath))
    } catch {
      throw Error.dataFileloadFailed(path: filePath, underlyingError: error)
    }
    return try documentationData(forData: data, offset: offset, length: length, compressionAlgorithm: compressionAlgorithm)
  }

  public static func documentationRawData(
    forRootPath rootPath: String,
    fileID: Int,
    compressionAlgorithm: CompressionAlgorithm
  ) throws -> Data {
    let filePath = (rootPath as NSString).appendingPathComponent("fs/\(fileID)")
    let data: Data
    do {
      data = try Data(contentsOf: URL(filePath: filePath))
    } catch {
      throw Error.dataFileloadFailed(path: filePath, underlyingError: error)
    }
    return try documentationRawData(forData: data, compressionAlgorithm: compressionAlgorithm)
  }

  public static func documentationRawData(forData data: Data, compressionAlgorithm: CompressionAlgorithm) throws -> Data {
    switch compressionAlgorithm {
    case .uncompressed:
      return data
    case .lzfse:
      do {
        return try data.decompressed(algorithm: .lzfse)
      } catch {
        throw Error.decompressFailed(underlyingError: error)
      }
    case .brotli:
      do {
        return try data.decompressed(algorithm: .brotli)
      } catch {
        throw Error.decompressFailed(underlyingError: error)
      }
    }
  }

}
