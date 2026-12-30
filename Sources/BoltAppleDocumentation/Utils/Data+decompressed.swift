//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Compression
import Foundation

extension Data {

  func decompressed(bufferSize: Int = 65536, algorithm: Compression.Algorithm) throws -> Data {
    var decompressed = Data()
    var currentIndex = startIndex
    let filter = try InputFilter(.decompress, using: algorithm) { (length: Int) -> Data? in
      guard currentIndex < endIndex else {
        return nil
      }
      let end = index(currentIndex, offsetBy: length, limitedBy: endIndex) ?? endIndex
      let chunk = self[currentIndex..<end]
      currentIndex = end
      return chunk
    }
    while let page = try filter.readData(ofLength: bufferSize) {
      decompressed.append(page)
    }
    return decompressed
  }

}
