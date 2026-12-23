# onnxruntime 1.20.0 pod mirror

A mirror of Microsoft's `onnxruntime-c` and `onnxruntime-objc` 1.20.0 CocoaPods archives, for `nauknauk_mobile`.

The official podspecs download `https://download.onnxruntime.ai/pod-archive-<pod>-1.20.0.zip`, and since 2026-12-08
that host serves a `*.azureedge.net` certificate and 404s
([microsoft/onnxruntime#34408](https://github.com/microsoft/onnxruntime/issues/34408)), so `pod install` fails.

| Pod | Tag | Files |
|---|---|---|
| `onnxruntime-c` | `1.20.0` | `Headers/`, `onnxruntime.xcframework/` |
| `onnxruntime-objc` | `objc-1.20.0` | `objectivec/` |

Each `<pod>.podspec.json` is the official CocoaPods trunk podspec with only `source` changed to this repository. The
files at the tags above are the archives' contents as CocoaPods cached them from the official URL before it broke:

- `onnxruntime-objc`: `objectivec/` and `LICENSE` match `microsoft/onnxruntime` at `v1.20.0` (c4fb724) byte for byte.
- `onnxruntime-c`: the headers match the `Microsoft.ML.OnnxRuntime` 1.20.0 NuGet package byte for byte. Its iOS
  binaries are a separate build of the same release: every named symbol matches, and only compiler-numbered
  `GCC_except_table` labels differ.

## Swift Package Manager

The iOS device and simulator framework plists on `main` add `MinimumOSVersion` set to `15.0` to match the
iOS deployment target of the consuming Swift package. Xcode links ONNX Runtime statically and embeds a
framework stub. App Store Connect requires the minimum OS version in the embedded framework's plist.
The static libraries, headers and macOS slice are unchanged.

Package the XCFramework from the repository root and compute the checksum of the exact ZIP to distribute.

```sh
git archive --format=zip --output=onnxruntime.xcframework.zip HEAD onnxruntime.xcframework
swift package compute-checksum onnxruntime.xcframework.zip
```

Use a new release tag for the updated archive so that consumers pinned to the original `1.20.0` URL and
checksum can still resolve it.

### Static library release

The `1.20.0-static.1` release holds an `onnxruntime.xcframework.zip` with static libraries instead of frameworks. Its
SwiftPM checksum is `7ef7c67fbe4ca09412c2808793fe873db96381980cb0cfcb8ed9751996c00b29`.

- **Why.** Xcode embeds a framework from a SwiftPM binary target even when it is static, and App Store Connect validates
  that framework's `Info.plist`. A library xcframework has no framework, so nothing is embedded and the plist values
  above no longer matter.
- **Libraries.** The iOS device and simulator archives are the framework binaries above, byte for byte. The macOS
  slice is not included.
- **Headers.** The C and C++ headers sit under `Headers/onnxruntime/`. `onnxruntime-objc` built with `SPM_BUILD`
  includes them as `<onnxruntime/...>`.

`scripts/package_static_xcframework.sh <output.zip>` rebuilds the archive from `onnxruntime.xcframework` and prints
the SwiftPM checksum of the ZIP. Consumers pin the checksum of the published asset.

ONNX Runtime is MIT licensed; see `LICENSE`.
