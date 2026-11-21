#!/usr/bin/env bash 
set -euo pipefail

ROOT="$HOME/.dotfiles"
SRC="$ROOT/.build/treesitter-src"
DST="$ROOT/treesitter_parsers"

mkdir -p "$SRC" "$DST"

build_parser() {
  local name="$1"
  local repo="$2"
  local subdir="${3:-src}"

  local dir="$SRC/$name"
  rm -rf "$dir"
  git clone --depth 1 "$repo" "$dir"

  pushd "$dir" >/dev/null

  local sources=("$subdir/parser.c")
  [[ -f "$subdir/scanner.c" ]] && sources+=("$subdir/scanner.c")
  [[ -f "$subdir/scanner.cc" ]] && sources+=("$subdir/scanner.cc")
  [[ -f "$subdir/scanner.cpp" ]] && sources+=("$subdir/scanner.cpp")

  local compiler="cc"
  if [[ -f "$subdir/scanner.cc" || -f "$subdir/scanner.cpp" ]]; then
    compiler="c++"
  fi

  "$compiler" -O2 -fPIC -shared "${sources[@]}" -I"$subdir" -o "$DST/$name.so"

  popd >/dev/null
}

# Core web-dev + config parsers
build_parser html        https://github.com/tree-sitter/tree-sitter-html
build_parser css         https://github.com/tree-sitter/tree-sitter-css
build_parser javascript  https://github.com/tree-sitter/tree-sitter-javascript
build_parser typescript   https://github.com/tree-sitter/tree-sitter-typescript typescript/src
build_parser tsx         https://github.com/tree-sitter/tree-sitter-typescript tsx/src
build_parser json        https://github.com/tree-sitter/tree-sitter-json
build_parser yaml        https://github.com/tree-sitter-grammars/tree-sitter-yaml
build_parser bash        https://github.com/tree-sitter/tree-sitter-bash
build_parser lua         https://github.com/tree-sitter-grammars/tree-sitter-lua
build_parser hcl         https://github.com/tree-sitter-grammars/tree-sitter-hcl

echo "Tree-sitter parsers built in: $DST"
