# Fork Cleanup - Applied Fixes

## ✅ Fixed Issues

### 1. Hardcoded Explorer URLs in Deployment Scripts
**File**: `contracts/scripts/tasks.js`
- **Changed**: All hardcoded `explorer.vitruveo.xyz` URLs now use `EXPLORER_URL` environment variable
- **Action Required**: Set `EXPLORER_URL` environment variable in your deployment environment

### 2. External Redirects JSON Default
**File**: `studio-worker/src/constants/vitruveo.ts`
- **Changed**: Removed default external URL (`https://luanbian.github.io/redirects-vtru/data.json`)
- **Action Required**: Set `REDIRECTS_JSON` or `NEXT_PUBLIC_REDIRECTS_JSON` environment variable

### 3. Hardcoded S3 URLs
**File**: `creator-contracts/scripts/consignAsset.js`
- **Changed**: Now uses `TOKEN_URI_BASE_URL` environment variable
- **Action Required**: Set `TOKEN_URI_BASE_URL` to your S3 bucket URL

### 4. Hardcoded Website URLs
**File**: `creator-contracts/scripts/mintAsset.js`
- **Changed**: Now uses `TOKEN_URI_BASE_URL` environment variable (with fallback)
- **Action Required**: Set `TOKEN_URI_BASE_URL` to your website URL

### 5. Package.json Repository URLs
**File**: `studio-worker/package.json`
- **Changed**: Updated to placeholder `YOUR_ORG/YOUR_REPO`
- **Action Required**: Update to your actual repository URLs

## ⚠️ Remaining Issues (Manual Review Required)

### RSS Workers Using Redirects
**Files**: 
- `studio-worker/src/workers/rss/actions/consign/check.ts`
- `studio-worker/src/workers/rss/actions/curateStack/check.ts`

These files fetch redirects and use `redirects.common.vitruveo.base_url`. Since we removed the default redirects URL, these will fail unless `REDIRECTS_JSON` is set.

**Options**:
1. Set `REDIRECTS_JSON` environment variable to your redirects JSON
2. Update these workers to use chain-config instead
3. Host redirects JSON internally

### Search-Web Redirects Dependency
**Files**: Multiple files in `search-web/src/`

The search-web application heavily depends on redirects JSON for:
- Platform URLs (search, stores, slideshow)
- Explorer URLs
- Network RPC URLs

**Options**:
1. Set `NEXT_PUBLIC_REDIRECTS_JSON` environment variable
2. Host redirects JSON on your own server/CDN
3. Refactor to use environment variables directly (larger change)

## 📋 Environment Variables to Set

Add these to your `.env` files:

```env
# Explorer URL (for deployment scripts)
EXPLORER_URL=https://your-explorer.com

# Redirects JSON (required for RSS workers and search-web)
REDIRECTS_JSON=https://your-server.com/redirects.json
NEXT_PUBLIC_REDIRECTS_JSON=https://your-server.com/redirects.json

# Token/Asset URLs
TOKEN_URI_BASE_URL=https://your-s3-bucket.s3.amazonaws.com
```

## 🔍 Verification Checklist

- [ ] Set `EXPLORER_URL` for contract deployments
- [ ] Set `REDIRECTS_JSON` for RSS workers
- [ ] Set `NEXT_PUBLIC_REDIRECTS_JSON` for search-web
- [ ] Set `TOKEN_URI_BASE_URL` for asset scripts
- [ ] Update package.json repository URLs
- [ ] Test RSS workers with new redirects URL
- [ ] Test search-web with new redirects URL
- [ ] Verify no external API calls to original project


