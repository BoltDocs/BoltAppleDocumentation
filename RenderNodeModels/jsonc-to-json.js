//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

"use strict";

const fs = require("fs");
const { parse, printParseErrorCode } = require("jsonc-parser");

const [, , inputPath, outputPath] = process.argv;
if (!inputPath || !outputPath) {
  console.error("Usage: node jsonc-to-json.js <input.jsonc> <output.json>");
  process.exit(1);
}

const source = fs.readFileSync(inputPath, "utf8");
const errors = [];
const data = parse(source, errors, { allowTrailingComma: false });

if (errors.length > 0) {
  for (const err of errors) {
    const prefix = source.slice(0, err.offset);
    const line = prefix.split("\n").length;
    const column = err.offset - prefix.lastIndexOf("\n");
    console.error(
      `${inputPath}:${line}:${column}: ${printParseErrorCode(err.error)}`,
    );
  }
  process.exit(1);
}

fs.writeFileSync(outputPath, JSON.stringify(data, null, 2));
