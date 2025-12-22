# Converting Maven Dependency to Gradle

## Maven XML Format → Gradle Format

### Maven XML:
```xml
<dependency>
  <groupId>com.aditya.toastylibrary</groupId>
  <artifactId>toastylibrarydemo</artifactId>
  <version>1.0.0</version>
</dependency>
```

### Gradle Format:
```gradle
implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")
```

## Conversion Pattern

**Maven:**
```xml
<dependency>
  <groupId>GROUP_ID</groupId>
  <artifactId>ARTIFACT_ID</artifactId>
  <version>VERSION</version>
</dependency>
```

**Gradle:**
```gradle
implementation("GROUP_ID:ARTIFACT_ID:VERSION")
```

## Important Notes

### 1. Repository Configuration Required

**For GitHub Packages dependency to work, you need:**

```gradle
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
```

**And credentials in `gradle.properties`:**
```properties
githubUsername=your_username
githubToken=your_token
```

### 2. Dependency Configuration Types

| Gradle Configuration | When to Use |
|---------------------|-------------|
| `implementation` | Runtime dependency (most common) ✅ |
| `api` | Expose dependency to consumers |
| `compileOnly` | Compile-time only, not runtime |
| `runtimeOnly` | Runtime only, not compile-time |
| `testImplementation` | For test dependencies |

### 3. Version Management

**Fixed version:**
```gradle
implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")
```

**Dynamic version (from properties):**
```gradle
def libraryVersion = project.findProperty("libraryVersion") ?: "1.0.0"
implementation("com.aditya.toastylibrary:toastylibrarydemo:${libraryVersion}")
```

**Version ranges (not recommended for production):**
```gradle
implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.+")  // Latest 1.0.x
implementation("com.aditya.toastylibrary:toastylibrarydemo:[1.0.0,2.0.0)")  // Range
```

## Your Specific Dependency

### What was added:
```gradle
implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")
```

### Repository needed:
This dependency requires access to GitHub Packages. Make sure you have:

1. **Repository configured** in `build.gradle`
2. **Credentials** in `gradle.properties` or environment variables
3. **Access** to the GitHub repository

### If using local .aar instead:
If you want to use a local .aar file for `toastylibrarydemo`:

```gradle
// Remove Maven dependency
// implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")

// Use local .aar with flatDir
implementation(name: 'toastylibrarydemo-release', ext: 'aar')
```

And place the file at: `android/libs/toastylibrarydemo-release.aar`

## Multiple Dependencies Example

```gradle
dependencies {
    // First dependency
    implementation("com.aditya.toastylibrary:toastylibrarydemo:1.0.0")
    
    // Second dependency
    implementation("com.aditya.toastylibrary:toastylibrary:1.0.0")
    
    // Local .aar dependency
    implementation(name: 'toastylibrary-release', ext: 'aar')
    
    // Test dependency
    testImplementation("org.jetbrains.kotlin:kotlin-test")
}
```

## Troubleshooting

### Error: Could not find dependency

**Cause:** Repository not configured or credentials missing

**Solution:**
1. Check repository is configured in `allprojects.repositories`
2. Verify credentials in `gradle.properties`
3. Confirm you have access to the GitHub repository

### Error: Authentication failed

**Cause:** Invalid GitHub token or username

**Solution:**
1. Verify token has `read:packages` permission
2. Check username is correct
3. Ensure token hasn't expired

