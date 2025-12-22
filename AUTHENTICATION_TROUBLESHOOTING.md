# GitHub Packages Authentication Troubleshooting

## 401 Unauthorized Error

**Error:**
```
Received status code 401 from server: Unauthorized
```

## Common Causes

### 1. Wrong Username

**Issue:** Using organization name instead of personal username

**For GitHub Packages authentication:**
- ✅ Use your **personal GitHub username** (the one that owns the token)
- ❌ Don't use organization name (even if package belongs to organization)

**Example:**
```properties
# Repository/package owner
githubOwner=Persistent-Mobile-Foundation  # Organization name ✅

# Authentication username (must be personal username)
githubUsername=your_personal_github_username  # Your personal account ✅
```

### 2. Invalid or Expired Token

**Check:**
- Token hasn't expired
- Token has `read:packages` permission
- Token hasn't been revoked

### 3. Token Doesn't Have Access

**For organization packages:**
- Token owner must have access to the organization
- Token must have permissions for that organization
- May need to authorize token for organization use

### 4. Token Format Issue

**Ensure token starts with:**
- `ghp_` for classic tokens
- `github_pat_` for fine-grained tokens

## Solution

### Step 1: Verify Your Personal GitHub Username

1. Go to GitHub → Your profile
2. Check your username (not organization name)
3. Use this for `githubUsername`

### Step 2: Update gradle.properties

```properties
# Repository owner (organization name)
githubOwner=Persistent-Mobile-Foundation

# Your personal GitHub username (for authentication)
githubUsername=YOUR_PERSONAL_USERNAME

# Your token
githubToken=ghp_...
```

### Step 3: Verify Token Permissions

1. Go to GitHub Settings → Developer settings → Personal access tokens
2. Check token has:
   - ✅ `read:packages`
   - ✅ Organization access (if needed)

### Step 4: Test Authentication

```bash
curl -u YOUR_USERNAME:YOUR_TOKEN \
  https://maven.pkg.github.com/Persistent-Mobile-Foundation/pmfbase/com/aditya/toastylibrary/toastylibrarydemo/1.0.0/toastylibrarydemo-1.0.0.pom
```

If this works, credentials are correct.

