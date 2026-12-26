//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

public struct AppleDocFileSystem {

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
    isCompressed: Bool
  ) throws -> Data {
    let data = try documentationRawData(forData: data, isCompressed: isCompressed)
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
    isCompressed: Bool
  ) throws -> Data {
    let filePath = (rootPath as NSString).appendingPathComponent("fs/\(fileID)")
    let data: Data
    do {
      data = try Data(contentsOf: URL(filePath: filePath))
    } catch {
      throw Error.dataFileloadFailed(path: filePath, underlyingError: error)
    }
    return try documentationData(forData: data, offset: offset, length: length, isCompressed: isCompressed)
  }

  public static func documentationRawData(forRootPath rootPath: String, fileID: Int, isCompressed: Bool) throws -> Data {
    let filePath = (rootPath as NSString).appendingPathComponent("fs/\(fileID)")
    let data: Data
    do {
      data = try Data(contentsOf: URL(filePath: filePath))
    } catch {
      throw Error.dataFileloadFailed(path: filePath, underlyingError: error)
    }
    return try documentationRawData(forData: data, isCompressed: isCompressed)
  }

  public static func documentationRawData(forData data: Data, isCompressed: Bool) throws -> Data {
    guard isCompressed else {
      return data
    }
    do {
      return try data.brotliDecompressed()
    } catch {
      throw Error.decompressFailed(underlyingError: error)
    }
  }

}
