# GitHub Packages Setup for toastylibrarydemo

## Package Information

**Package URL:** [https://github.com/Persistent-Mobile-Foundation/pmfbase/packages/2722927](https://github.com/Persistent-Mobile-Foundation/pmfbase/packages/2722927)

**Maven Coordinates:**
- **Group ID:** `com.aditya.toastylibrary`
- **Artifact ID:** `toastylibrarydemo`
- **Version:** `1.0.0`

## Configuration Changes Made

### 1. Plugin's `android/build.gradle`

**Repository Configuration:**
```gradle
allprojects {
    repositories {
        maven {
            def githubOwner = project.findProperty("githubOwner") ?: "Persistent-Mobile-Foundation"
            def githubRepo = project.findProperty("githubRepo") ?: "pmfbase"
            url = uri("https://maven.pkg.github.com/${githubOwner}/${githubRepo}")
            credentials {
                username = project.findProperty("githubUsername") ?: System.getenv("GITHUB_USERNAME") ?: ""
                password = project.findProperty("githubToken") ?: System.getenv("GITHUB_TOKEN") ?: ""
            }
        }
    }
}
```

**Dependency:**
```gradle
dependencies {
    implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")
}
```

### 2. Plugin's `android/gradle.properties`

```properties
githubOwner=Persistent-Mobile-Foundation
githubRepo=pmfbase
githubUsername=your_username
githubToken=your_personal_access_token
```

### 3. Example App's `example/android/build.gradle.kts`

**Repository Configuration (Kotlin DSL):**
```kotlin
allprojects {
    repositories {
        maven {
            val githubOwner = project.findProperty("githubOwner") as String? ?: "Persistent-Mobile-Foundation"
            val githubRepo = project.findProperty("githubRepo") as String? ?: "pmfbase"
            url = uri("https://maven.pkg.github.com/${githubOwner}/${githubRepo}")
            credentials {
                username = project.findProperty("githubUsername") as String?
                    ?: System.getenv("GITHUB_USERNAME")
                    ?: ""
                password = project.findProperty("githubToken") as String?
                    ?: System.getenv("GITHUB_TOKEN")
                    ?: ""
            }
        }
    }
}
```

### 4. Example App's `example/android/gradle.properties`

Same configuration as plugin's gradle.properties

## Authentication

### Required Permissions

Your GitHub Personal Access Token needs:
- ✅ `read:packages` - To download packages
- ✅ `write:packages` - If you need to publish (optional)

### Where to Store Credentials

**Option 1: gradle.properties (Current)**
```properties
githubUsername=your_username
githubToken=your_token
```
**Note:** Make sure `gradle.properties` is in `.gitignore`

**Option 2: Environment Variables**
```bash
export GITHUB_USERNAME=your_username
export GITHUB_TOKEN=your_token
```

## Testing the Setup

### 1. Sync Gradle
```bash
cd android
./gradlew --refresh-dependencies
```

### 2. Build the Plugin
```bash
cd example
flutter clean
flutter pub get
flutter build apk
```

### 3. Verify Dependency Resolution

Check if dependency is downloaded:
```bash
cd android
./gradlew dependencies --configuration debugRuntimeClasspath | grep toastylibrarydemo
```

Expected output:
```
+--- com.aditya.toastylibrary:toastylibrarydemo:1.0.0
```

## Troubleshooting

### Error: Could not find dependency

**Possible causes:**
1. Repository not configured correctly
2. Invalid credentials
3. No access to the repository

**Solution:**
1. Verify repository URL matches: `https://maven.pkg.github.com/Persistent-Mobile-Foundation/pmfbase`
2. Check credentials in `gradle.properties`
3. Verify token has `read:packages` permission
4. Confirm you have access to `Persistent-Mobile-Foundation/pmfbase` repository

### Error: Authentication failed

**Possible causes:**
1. Invalid token
2. Token expired
3. Wrong username

**Solution:**
1. Generate new Personal Access Token
2. Verify token hasn't expired
3. Check username is correct

### Error: 401 Unauthorized

**Possible causes:**
1. Repository is private and you don't have access
2. Token doesn't have required permissions

**Solution:**
1. Request access to `Persistent-Mobile-Foundation/pmfbase` repository
2. Ensure token has `read:packages` permission

## Summary

✅ **Repository:** `Persistent-Mobile-Foundation/pmfbase`  
✅ **Dependency:** `com.aditya.toastylibrary:toastylibrarydemo:1.0.0`  
✅ **Authentication:** Configured via gradle.properties  
✅ **Status:** Ready to use

## Next Steps

1. ✅ Verify credentials are correct
2. ✅ Sync Gradle to download dependency
3. ✅ Test build to ensure everything works
4. ✅ Update Kotlin code to use classes from `toastylibrarydemo` if needed

