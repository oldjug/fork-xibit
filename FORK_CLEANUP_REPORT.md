# Fork Cleanup Report - External API/Service References

## 🔴 Critical Issues (Need Immediate Attention)

### 1. Hardcoded Vitruveo Explorer URLs
**Location**: `contracts/scripts/tasks.js`
- Lines 143, 164, 184, 208: Hardcoded `explorer.vitruveo.xyz` URLs
- **Impact**: Deployment scripts will link to wrong explorer
- **Fix**: Use environment variable or chain-config

### 2. External Redirects JSON Fetching
**Location**: Multiple files
- `studio-worker/src/constants/vitruveo.ts`: Defaults to `https://luanbian.github.io/redirects-vtru/data.json`
- `search-web/src/app/components/Store/providers/wagmiProvider.tsx`: Fetches redirects and updates Vitruveo network configs
- `studio-worker/src/workers/rss/actions/*/check.ts`: Uses `redirects.common.vitruveo.base_url`
- **Impact**: System fetches configuration from external source, may break if URL changes
- **Fix**: Host redirects JSON internally or use environment variables

### 3. Hardcoded S3 URLs
**Location**: `creator-contracts/scripts/consignAsset.js`
- Line 36: `https://vitruveo-studio-production-token.s3.amazonaws.com/...`
- **Impact**: Scripts point to original project's S3 bucket
- **Fix**: Use environment variable for S3 bucket URL

### 4. Hardcoded Website URLs
**Location**: `creator-contracts/scripts/mintAsset.js`
- Line 24: `https://www.vitruveo.xyz`
- **Impact**: Scripts reference original project website
- **Fix**: Use environment variable

## ⚠️ Medium Priority Issues

### 5. Package.json Repository URLs
**Location**: `studio-worker/package.json`
- Lines 18, 24, 26: Point to `https://github.com/Vitruveo/vtru-studio-worker`
- **Impact**: Cosmetic, but confusing for contributors
- **Fix**: Update to your repository URLs

### 6. Search-Web Heavy Redirects Dependency
**Location**: `search-web/src/` (multiple files)
- Many components fetch and use redirects from external source
- Uses `state.redirects.data[NODE_ENV].vitruveo.*` and `state.redirects.data[NODE_ENV].xibit.*`
- **Impact**: Frontend depends on external configuration
- **Fix**: Consider hosting redirects JSON internally or using environment variables

## ✅ Already Fixed/Configurable

- ✅ RPC endpoints: All use environment variables
- ✅ API base URLs: Use environment variables with localhost defaults
- ✅ Chain configs: Use chain-config system
- ✅ Explorer URLs: Most use chain-config (except deployment scripts)

## 📋 Recommended Actions

1. **Immediate**: Fix hardcoded URLs in deployment scripts
2. **High Priority**: Set up internal redirects JSON or use environment variables
3. **Medium Priority**: Update package.json repository URLs
4. **Review**: Audit all external API calls to ensure they're configurable

## 🔧 Quick Fixes

See `FORK_CLEANUP_FIXES.md` for specific code changes.


