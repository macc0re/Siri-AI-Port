# Siri AI Port

Native SwiftUI foundation for an independent Siri-inspired assistant app.

## Requirements
- Xcode 27.2 or later
- XcodeGen
- iOS/iPadOS 27.0 or later

## Build locally
1. Install XcodeGen (`brew install xcodegen`).
2. Run `xcodegen generate`.
3. Open `SiriAIPort.xcodeproj`.
4. Select the `SiriAIPort` scheme and build for an iOS 27 simulator or device.

## Structure
- `Sources/App`: application entry point
- `Sources/Models`: SwiftData persistence models
- `Sources/Features/Library`: conversation library
- `Sources/Features/Chat`: chat interface
- `Sources/Features/Settings`: settings screen
- `Sources/DesignSystem`: reusable visual components
- `Resources`: Info.plist
- `.github/workflows`: unsigned GitHub Actions build

## Current scope
Foundation only. Conversations and user messages are stored locally. No AI provider is connected yet, and the app does not fabricate assistant replies.

## Build artifact
GitHub Actions builds an unsigned app and packages it as an unsigned IPA artifact. The IPA still needs to be signed before ordinary installation.

Bundle ID: `com.mac.core.siriaipport`
Minimum deployment target: iOS 27.0
