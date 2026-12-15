# onnxruntime-c 1.20.0 pod mirror

A mirror of Microsoft's `onnxruntime-c` 1.20.0 CocoaPods archive, for `nauknauk_mobile`.

The official podspec downloads `https://download.onnxruntime.ai/pod-archive-onnxruntime-c-1.20.0.zip`, and since
2026-12-08 that host serves a `*.azureedge.net` certificate and 404s
([microsoft/onnxruntime#34408](https://github.com/microsoft/onnxruntime/issues/34408)), so `pod install` fails.

- `LICENSE`, `Headers/` and `onnxruntime.xcframework/` are the archive's contents as CocoaPods cached them from that
  URL before it broke. The headers match the `Microsoft.ML.OnnxRuntime` 1.20.0 NuGet package byte for byte. Its iOS
  binaries are a separate build of the same release: every named symbol matches, and only compiler-numbered
  `GCC_except_table` labels differ.
- `onnxruntime-c.podspec.json` is the official CocoaPods trunk podspec with only `source` changed to this repository.

ONNX Runtime is MIT licensed; see `LICENSE`.
