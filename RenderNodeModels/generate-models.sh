#!/bin/bash
#
# Copyright (C) 2026 Bolt Contributors
#
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/
#

set -eo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd "$script_dir/.." && pwd)

work_dir="$script_dir/tmp"
mkdir -p "$work_dir"
trap 'rm -rf "$work_dir"' EXIT

node "$script_dir/jsonc-to-json.js" \
  "$script_dir/RenderNode.spec.jsonc" \
  "$work_dir/RenderNode.spec.json"

npm --prefix "$script_dir" exec --no -- quicktype \
  --src-lang openapi "$work_dir/RenderNode.spec.json" \
  --lang swift \
  --access-level public \
  --acronym-style original \
  --no-initializers \
  --final-classes \
  --density dense \
  --out "$work_dir/Models.swift"

cat > "$work_dir/DocumentationRenderNode.swift" <<'SWIFT'
//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

SWIFT

sed -n '/^import Foundation$/,$p' "$work_dir/Models.swift" >> "$work_dir/DocumentationRenderNode.swift"
grep -q '^public struct DocumentationRenderNode:' "$work_dir/DocumentationRenderNode.swift"
mv "$work_dir/DocumentationRenderNode.swift" "$repo_root/Sources/BoltAppleDocumentation/Models/DocumentationRenderNode.generated.swift"
