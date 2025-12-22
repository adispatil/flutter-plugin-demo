# pmfdemo

A Flutter plugin that integrates with the Toasty library from GitHub Packages to show native Android toasts.

## Features

- Shows native Android toast messages using the Toasty library
- Supports different toast types: normal, success, error, warning, info
- Configurable duration (SHORT or LONG)

## Getting Started

### Prerequisites

1. A GitHub Personal Access Token (PAT) with `read:packages` permission
2. Access to the private repository `adispatil/Toasty-Library`

### Setup

#### 1. Configure GitHub Packages Authentication

The configuration is already set up in `android/gradle.properties`. The file contains:
- `libraryVersion` - Version of the Toasty library (currently 1.0.0)
- `githubOwner` - GitHub repository owner (adispatil)
- `githubRepo` - Repository name (Toasty-Library)
- `githubUsername` - Your GitHub username
- `githubToken` - Your GitHub Personal Access Token

**Note:** The `gradle.properties` file is excluded from git to keep your credentials secure. Make sure the file exists with the required properties.

**Alternative: Using Environment Variables**

You can also use environment variables instead:
- `GITHUB_USERNAME` - Your GitHub username
- `GITHUB_TOKEN` - Your GitHub Personal Access Token

The build script will automatically use these if the properties file is not found.

#### 2. Toasty Library Dependency

The library dependency is already configured in `android/build.gradle`:
- Group ID: `com.adispatil`
- Artifact ID: `toasty-library`
- Version: `1.0.0` (configurable via `libraryVersion` property)

#### 3. Update Kotlin Implementation

In `android/src/main/kotlin/com/demoplugin/pmf/pmfdemo/PmfdemoPlugin.kt`, update the toast implementation to use the actual Toasty library API. The file contains commented examples of common patterns.

Replace the placeholder implementation with the actual Toasty library import and method calls based on your library's API.

### Usage

```dart
import 'package:pmfdemo/pmfdemo.dart';

// Show a simple toast
await Pmfdemo().showToast(message: 'Hello, World!');

// Show a success toast with long duration
await Pmfdemo().showToast(
  message: 'Operation successful!',
  duration: 1, // 0 = SHORT, 1 = LONG
  type: 'success', // normal, success, error, warning, info
);

// Show an error toast
await Pmfdemo().showToast(
  message: 'Something went wrong!',
  type: 'error',
);
```

## API Reference

### `showToast`

Shows a native Android toast message using the Toasty library.

**Parameters:**
- `message` (required): The message to display in the toast
- `duration` (optional): Duration of the toast (0 = SHORT, 1 = LONG). Defaults to 0.
- `type` (optional): Type of toast (normal, success, error, warning, info). Defaults to "normal".

**Returns:** `Future<void>`

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# flutter-plugin-demo
