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
files are the archives' contents as CocoaPods cached them from the official URL before it broke:

- `onnxruntime-objc`: `objectivec/` and `LICENSE` match `microsoft/onnxruntime` at `v1.20.0` (c4fb724) byte for byte.
- `onnxruntime-c`: the headers match the `Microsoft.ML.OnnxRuntime` 1.20.0 NuGet package byte for byte. Its iOS
  binaries are a separate build of the same release: every named symbol matches, and only compiler-numbered
  `GCC_except_table` labels differ.

ONNX Runtime is MIT licensed; see `LICENSE`.
