//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

import GRDB

public struct CacheDBDataEntity: Codable, TableRecord, FetchableRecord, Sendable {

  public enum CodingKeys: String, CodingKey  {
    case rowId = "row_id"
    case data = "data"
    case isCompressed = "is_compressed"
  }

  public static let databaseTableName = "data"

  public var rowId: Int
  public var data: Data?
  public var isCompressed: Bool

}
