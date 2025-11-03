# Why We Added These Build.gradle Configurations

## Understanding the Two Different Approaches

### **Approach 1: Local .aar File (Current Setup)**

#### Why `flatDir { dirs("libs") }` is needed:

```gradle
repositories {
    flatDir {
        dirs("libs")  // 👈 This tells Gradle: "Look for dependencies in the local 'libs' folder"
    }
}

dependencies {
    implementation(name: 'toastylibrary-release', ext: 'aar')  // 👈 This says: "Find a file named toastylibrary-release.aar"
}
```

**Explanation:**
- When you use `implementation(name: 'toastylibrary-release', ext: 'aar')`, Gradle needs to know WHERE to find this file
- `flatDir` tells Gradle: "Search in a local directory, not a remote Maven repository"
- Without `flatDir`, Gradle would look in Maven Central, Google, etc., and fail
- **This is ONLY needed when using local .aar files**

**What happens without it:**
```
❌ Error: Could not find :toastylibrary-release:.
Searched in:
  - https://dl.google.com/dl/android/maven2/...
  - https://repo.maven.apache.org/maven2/...
  - https://maven.pkg.github.com/...
```

---

### **Approach 2: GitHub Packages (Recommended)**

#### Why GitHub Packages Maven repository is needed:

```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/adispatil/Toasty-Library")  // 👈 This tells Gradle: "Look for dependencies at this URL"
        credentials {
            username = ...
            password = ...
        }
    }
}

dependencies {
    implementation("com.aditya.toastylibrary:toastylibrary:1.0.0")  // 👈 Standard Maven dependency format
}
```

**Explanation:**
- When you use `implementation("com.aditya.toastylibrary:toastylibrary:1.0.0")`, Gradle needs to know which Maven repository to query
- By default, Gradle only checks:
  - `google()` - Google's Maven repository
  - `mavenCentral()` - Maven Central repository
- **GitHub Packages is NOT in the default list**, so you MUST add it
- Without this, Gradle won't know where to download the dependency from

**What happens without it:**
```
❌ Error: Could not find com.aditya.toastylibrary:toastylibrary:1.0.0
Searched in:
  - https://dl.google.com/dl/android/maven2/...  ✅ Checked
  - https://repo.maven.apache.org/maven2/...      ✅ Checked
  - https://maven.pkg.github.com/...              ❌ NOT CHECKED (because not configured)
```

---

## Key Differences

| Feature | `flatDir` (Local .aar) | `maven { url = ... }` (GitHub Packages) |
|---------|------------------------|------------------------------------------|
| **Purpose** | Find files in local folder | Find dependencies in remote Maven repository |
| **Location** | Local file system | Remote server (GitHub) |
| **Dependency Format** | `implementation(name: 'file', ext: 'aar')` | `implementation("group:artifact:version")` |
| **Authentication** | Not needed | Required (username/token) |
| **Version Control** | Manual file management | Automatic via version number |
| **Distribution** | Client must have .aar file | Automatic download |

---

## Why We Added BOTH (But Only Use ONE)

### In Plugin's `android/build.gradle`:

**Current setup (Local .aar):**
```gradle
repositories {
    flatDir {
        dirs 'libs'  // ✅ ACTIVE - Needed to find local .aar file
    }
    // maven { ... }  // ❌ COMMENTED - Not needed for local .aar
}

dependencies {
    implementation(name: 'toastylibrary-release', ext: 'aar')  // Uses flatDir
}
```

### If Using GitHub Packages:

**Recommended setup:**
```gradle
repositories {
    // flatDir { ... }  // ❌ NOT NEEDED - No local .aar file
    maven {
        url = uri("https://maven.pkg.github.com/adispatil/Toasty-Library")  // ✅ ACTIVE - Needed to find remote dependency
        credentials { ... }
    }
}

dependencies {
    implementation("com.aditya.toastylibrary:toastylibrary:1.0.0")  // Uses Maven repository
}
```

---

## Why We Added GitHub Packages Config in Example App?

We added it to the **example app's** `build.gradle.kts` for the same reason:

**The plugin depends on the .aar library.**
- When the example app builds, it includes the plugin
- The plugin needs to resolve its dependency (the .aar)
- The example app's build system must know where to find that dependency

**Flow:**
```
Example App
    └── Depends on Plugin (pmfdemo)
            └── Depends on Toasty Library (.aar)
                    └── Needs to know WHERE to find it
                            ├── flatDir → "Look locally"
                            └── Maven → "Look on GitHub"
```

---

## Do Clients Need This Configuration?

### Scenario 1: Using Local .aar (Current)

**Client MUST add to their `android/build.gradle`:**
```gradle
repositories {
    flatDir {
        dirs 'libs'  // ✅ REQUIRED
    }
}
```

**AND** must:
- Copy `toastylibrary-release.aar` to their `android/libs/` folder
- Manually update when library changes

### Scenario 2: Using GitHub Packages (Recommended)

**Client MUST add to their `android/build.gradle`:**
```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/adispatil/Toasty-Library")
        credentials {
            username = project.findProperty("githubUsername")
            password = project.findProperty("githubToken")
        }
    }
}
```

**AND** must:
- Add GitHub credentials to `gradle.properties`
- No manual file copying needed
- Automatic version updates

---

## Summary

| Question | Answer |
|----------|--------|
| **Why flatDir?** | To find local .aar files in the `libs/` folder |
| **Why GitHub Packages maven?** | To download dependencies from GitHub Packages repository |
| **Do we need both?** | **NO** - Use ONE or the OTHER, not both |
| **Which is better?** | **GitHub Packages** - Cleaner, easier, production-ready |
| **Do clients need this?** | **YES** - Clients need the same repository configuration in their build.gradle |

---

## The Rule of Thumb

**If dependency uses:**
- `implementation(name: 'file', ext: 'aar')` → Need `flatDir`
- `implementation("group:artifact:version")` → Need `maven { url = ... }`

**Gradle needs to know WHERE to look:**
- Local files? → `flatDir`
- Remote repository? → `maven { url = ... }`

