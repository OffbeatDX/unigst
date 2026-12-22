#!/bin/sh
# Builds both unigst (CLI only) and unigstgui (GUI only).
set -e
cd "$(dirname "$0")"

cargo build --release --locked
target_dir=${CARGO_TARGET_DIR:-target}
install -m 755 "$target_dir/release/unigst" "$target_dir/release/unigstgui" .

echo "Copied unigst and unigstgui to $(pwd)"
