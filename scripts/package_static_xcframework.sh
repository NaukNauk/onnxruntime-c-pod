#!/bin/sh
# Repackages the iOS slices of this repository's onnxruntime.xcframework as a static-library xcframework
# and zips it.
# Usage: scripts/package_static_xcframework.sh <output.zip>
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
out=$(cd "$(dirname "${1:?usage: $0 <output.zip>}")" && pwd)/$(basename "$1")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

set --
for slice in ios-arm64 ios-arm64_x86_64-simulator; do
  fw="$root/onnxruntime.xcframework/$slice/onnxruntime.framework"
  dst="$work/$slice"
  mkdir -p "$dst/Headers/onnxruntime"
  # The framework binary is already a static archive.
  cp "$fw/onnxruntime" "$dst/libonnxruntime.a"
  # onnxruntime-objc includes the C API as <onnxruntime/...> when built with SPM_BUILD.
  cp "$fw"/Headers/*.h "$dst/Headers/onnxruntime/"
  set -- "$@" -library "$dst/libonnxruntime.a" -headers "$dst/Headers"
done

mkdir "$work/out"
xcodebuild -create-xcframework "$@" -output "$work/out/onnxruntime.xcframework"
rm -f "$out"
(cd "$work/out" && zip -qry "$out" onnxruntime.xcframework)
swift package compute-checksum "$out"
