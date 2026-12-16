# Windows Development Environment

Use `E:\repos\pod-caster` with the same origin as `~/coding/pod-player` on macOS. Use Git and PowerShell. Install or configure a Windows Swift toolchain and its prerequisites if needed before running Swift checks.

Windows can review architecture, edit docs and Swift sources, and develop or test Foundation-based domain logic, feed parsing, and merge policies using synthetic fixtures. Check the availability of FoundationXML and FoundationNetworking when adding portable parser or transport tests. Windows Swift execution has not been verified for this repository.

```powershell
swift --version
$check = Join-Path $env:TEMP 'pod-player-query-checks.exe'
swiftc PodPlayer/Domain/EpisodeQuery.swift PodPlayerTests/Domain/EpisodeQueryChecks.swift -o $check
if ($LASTEXITCODE -eq 0) { & $check }
```

Record Windows test results as host-side evidence. Use [macOS](macos.md) for Xcode validation, SwiftUI and SwiftData integration, Keychain, document import and AVFoundation behavior, simulator testing, signing, and device deployment.
