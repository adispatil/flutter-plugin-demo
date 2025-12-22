# Why Authentication is Required for Public GitHub Packages

## Important Distinction

**Public Source Code Repository ≠ Public Package Repository**

Even though the source code repository is public, **GitHub Packages ALWAYS requires authentication**, regardless of whether the repository is public or private.

---

## Why GitHub Packages Requires Authentication

### 1. GitHub's Policy

**GitHub Packages always requires authentication** for downloading packages, even if:
- ✅ The repository is public
- ✅ The package is public
- ✅ The source code is public

**This is by design** - GitHub treats packages differently from source code.

### 2. Rate Limiting

Authentication helps GitHub:
- Track usage
- Enforce rate limits
- Prevent abuse
- Monitor package access

### 3. Security & Accountability

Authentication provides:
- Audit trail of who downloads packages
- Better security controls
- Prevention of unauthorized bulk downloads

---

## How GitHub Packages Authentication Works

### Public Repository + Public Package = Still Need Auth

```
Repository: Persistent-Mobile-Foundation/pmfbase (public)
Package: com.aditya.toastylibrary:toastylibrarydemo:1.0.0 (public)
Authentication: ✅ Still Required
```

### What You Can Use

**For public packages, you can use:**
- ✅ Personal Access Token (PAT) - Works for public and private
- ✅ GitHub Actions token - In CI/CD pipelines
- ✅ Read-only token - Minimal permissions

**You DON'T need:**
- ❌ Full repository access
- ❌ Write permissions
- ❌ Admin access

---

## Token Permissions Needed

### Minimum Required Permissions

For **public** packages, your token needs:
- ✅ `read:packages` - To download packages

**That's it!** You don't need:
- ❌ `repo` - Repository access
- ❌ `write:packages` - Only needed for publishing
- ❌ Any other permissions

### Creating a Minimal Token

1. Go to GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. Select only: `read:packages`
4. Generate and copy token

This minimal token is safe to use even for public packages.

---

## Configuration for Public Packages

### Current Configuration (Still Correct)

Your `gradle.properties` is correct:
```properties
githubUsername=your_username
githubToken=your_read_packages_token
```

**Why it's still needed:**
- GitHub Packages API requires authentication
- Even public packages go through authenticated endpoints
- This is GitHub's security model

### Alternative: Using GitHub Actions

In CI/CD pipelines, you can use built-in tokens:
```yaml
- name: Build with GitHub Packages
  uses: actions/setup-java@v3
  with:
    distribution: 'temurin'
    java-version: '11'
```

But even in CI/CD, authentication is handled automatically by GitHub Actions.

---

## Comparison with Other Package Managers

### Maven Central (No Auth for Public)
```
Public packages → No authentication needed
```

### GitHub Packages (Always Requires Auth)
```
Public packages → Authentication required ✅
Private packages → Authentication required ✅
```

### npm Registry (Depends)
```
Public packages → Usually no auth (optional for scoped)
Private packages → Authentication required
```

---

## Best Practices for Public Packages

### 1. Use Minimal Token

**Create token with only:**
- `read:packages` permission

**Don't grant:**
- `repo` access
- `write` permissions
- `admin` access

### 2. Store Securely

**In gradle.properties:**
```properties
# Make sure gradle.properties is in .gitignore
githubToken=your_token_here
```

**Or use environment variables:**
```bash
export GITHUB_TOKEN=your_token_here
```

### 3. Use in CI/CD

**GitHub Actions example:**
```yaml
- name: Set up Gradle
  uses: gradle/gradle-build-action@v2
  with:
    gradle-version: '8.0'
  env:
    GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

---

## FAQ

### Q: Can I skip authentication for public packages?

**A:** ❌ No. GitHub Packages always requires authentication, even for public packages.

### Q: What's the minimum token permission?

**A:** ✅ `read:packages` - This is all you need for public packages.

### Q: Is this a security issue?

**A:** ❌ No. It's GitHub's design. Public source code is different from public packages.

### Q: Will clients need authentication too?

**A:** ✅ Yes. Every client using your plugin will need GitHub authentication to download the package.

### Q: Can I make it work without auth?

**A:** ❌ No. GitHub Packages API requires authentication. However, you could:
- Publish to Maven Central (no auth for public)
- Use a different package registry
- Mirror the package to a public Maven repository

---

## Impact on Your Plugin

### Current Setup (Correct)

Your configuration is correct:
```gradle
repositories {
    maven {
        url = uri("https://maven.pkg.github.com/Persistent-Mobile-Foundation/pmfbase")
        credentials {
            username = project.findProperty("githubUsername")
            password = project.findProperty("githubToken")
        }
    }
}
```

**This works for:**
- ✅ Public packages
- ✅ Private packages
- ✅ Both require the same authentication

### Client Requirements

**Every client using your plugin must:**
1. ✅ Have GitHub account
2. ✅ Create Personal Access Token with `read:packages`
3. ✅ Configure credentials in their `gradle.properties`

**Even though:**
- Repository is public
- Package is public
- Source code is public

---

## Summary

| Aspect | Public Repository | Private Repository |
|--------|------------------|-------------------|
| **Source Code Access** | ✅ No auth needed | ✅ Auth required |
| **Package Download** | ✅ **Auth required** | ✅ Auth required |
| **Token Permission** | `read:packages` | `read:packages` |
| **GitHub Policy** | Always requires auth | Always requires auth |

**Key Point:** GitHub Packages **always requires authentication**, regardless of repository visibility.

---

## Conclusion

**Why credentials are required:**
1. ✅ GitHub's security policy
2. ✅ Rate limiting and abuse prevention
3. ✅ Usage tracking
4. ✅ Consistent authentication model

**Your configuration is correct** - authentication is needed even for public packages.

**For clients:** They'll need GitHub authentication too, but it's a one-time setup with minimal permissions (`read:packages`).

