# Deployment Guide for pmfdemo Flutter Plugin

## Can We Deploy This Plugin to Clients?

**Yes, but with important considerations** depending on your distribution method.

## Distribution Methods

### Option 1: Publish to pub.dev (Recommended for Public Plugins)

**Pros:**
- Easy installation: `flutter pub add pmfdemo`
- Automatic dependency management
- Version control via semver
- Discoverable by Flutter community

**Cons:**
- **Cannot include .aar files directly** - pub.dev packages have size limits and don't support binary dependencies well
- Need to use remote Maven repository (GitHub Packages, Maven Central, etc.)

**Requirements:**
- Use GitHub Packages or another Maven repository for the .aar
- Clients need to configure authentication (for private repos)

### Option 2: Git Repository Dependency (Recommended for Private Plugins)

**Pros:**
- Works with private repositories
- Can include .aar files in the repository
- Full version control

**Cons:**
- Each client needs to:
  1. Add the .aar file to their project
  2. Configure `flatDir` repository in build.gradle
  3. Set up authentication if using remote Maven repo

**Usage in client's pubspec.yaml:**
```yaml
dependencies:
  pmfdemo:
    git:
      url: https://github.com/yourusername/pmfdemo.git
      ref: main
```

### Option 3: Local Path Dependency (Development Only)

**Pros:**
- Quick testing during development

**Cons:**
- Not suitable for production deployment
- Not scalable

## Challenges with Local .aar Files

### Current Setup: `implementation(name: 'toastylibrary-release', ext: 'aar')`

#### ✅ Play Store Approval
**Good News:** Google Play Store **WILL approve** apps using local .aar files. The store doesn't care about how dependencies are included, as long as:
- The app follows Play Store policies
- No malicious code is included
- Proper app signing

**Play Store doesn't care about:**
- Whether dependencies are local or remote
- Whether you use Maven, flatDir, or direct files
- How the .aar is included in your build

#### ❌ Distribution Challenges

**1. Client Setup Complexity**
Each client must manually:
```
1. Download/copy the .aar file
2. Create android/libs/ directory
3. Place toastylibrary-release.aar in libs/
4. Configure flatDir repository in build.gradle
5. Repeat for each version update
```

**2. Version Management**
- Hard to track which version of .aar each client is using
- No automatic updates
- Difficult to push security patches

**3. Build Configuration Required**
Clients need to modify their `android/build.gradle`:
```gradle
repositories {
    flatDir {
        dirs 'libs'
    }
}
```

**4. pub.dev Publishing Limitations**
- Cannot publish plugins with local .aar dependencies to pub.dev
- Package size limits
- Binary files not well supported

**5. Multi-Platform Issues**
- iOS clients don't need this, but Android does
- Configuration differs per platform

## Recommended Solutions

### Solution 1: Use GitHub Packages (Best for Private Libraries)

**Steps:**

1. **Keep your .aar in GitHub Packages:**
   ```groovy
   // In android/build.gradle
   allprojects {
       repositories {
           maven {
               url = uri("https://maven.pkg.github.com/adispatil/Toasty-Library")
               credentials {
                   username = project.findProperty("githubUsername") ?: System.getenv("GITHUB_USERNAME") ?: ""
                   password = project.findProperty("githubToken") ?: System.getenv("GITHUB_TOKEN") ?: ""
               }
           }
       }
   }
   
   dependencies {
       implementation("com.aditya.toastylibrary:toastylibrary:1.0.0")
   }
   ```

2. **Publish plugin to pub.dev or git:**
   - Plugin can be published normally
   - Clients configure GitHub authentication once

3. **Client Setup:**
   - Add plugin: `flutter pub add pmfdemo`
   - Configure GitHub token in `gradle.properties`
   - Done! No manual .aar file handling

**Benefits:**
- ✅ Clean distribution
- ✅ Version management
- ✅ Easy client setup
- ✅ Automatic updates possible
- ✅ Play Store approved
- ✅ Works with pub.dev

### Solution 2: Bundle .aar in Plugin Assets (Alternative)

**If you must use local .aar:**

1. **Include .aar in plugin package:**
   ```
   android/
     libs/
       toastylibrary-release.aar
   ```

2. **Configure flatDir in plugin's build.gradle:**
   ```gradle
   repositories {
       flatDir {
           dirs 'libs'
       }
   }
   ```

3. **Client Setup:**
   - Just add the plugin via pubspec.yaml
   - No additional configuration needed
   - The .aar comes with the plugin

**Limitations:**
- ❌ Can't publish to pub.dev (size limits)
- ❌ Works only with git dependencies
- ❌ Larger plugin package size

### Solution 3: Publish to Maven Central (For Public Libraries)

If your Toasty library can be made public:
- Publish to Maven Central
- Clients use standard Maven dependency
- No authentication needed
- Works seamlessly with pub.dev

## Migration Path

### Current State (Local .aar)
```
Plugin → Local .aar file → Client manually adds .aar → Works
```

### Recommended State (GitHub Packages)
```
Plugin → GitHub Packages → Client configures auth → Works automatically
```

### Steps to Migrate:

1. **Uncomment GitHub Packages in build.gradle**
2. **Update README with setup instructions**
3. **Remove local .aar dependency**
4. **Test with remote dependency**
5. **Publish plugin**

## Client Documentation Template

When distributing to clients, provide:

```markdown
## Installation

### 1. Add Plugin
Add to `pubspec.yaml`:
```yaml
dependencies:
  pmfdemo:
    git:
      url: https://github.com/yourusername/pmfdemo.git
      ref: main
```

### 2. Configure GitHub Authentication
Add to `android/gradle.properties`:
```properties
githubUsername=your_username
githubToken=your_personal_access_token
```

### 3. Run
```bash
flutter pub get
flutter run
```

That's it! No manual .aar file handling required.
```

## Conclusion

**For Production Deployment:**
- ✅ **Best:** Use GitHub Packages or Maven Central
- ⚠️ **Acceptable:** Local .aar via git repository (requires setup)
- ❌ **Not Recommended:** Local .aar for pub.dev publishing

**Play Store Approval:**
- ✅ All methods are Play Store approved
- ✅ No concerns with local .aar files

**Recommendation:**
Switch to GitHub Packages for clean, maintainable distribution that works with pub.dev publishing.

