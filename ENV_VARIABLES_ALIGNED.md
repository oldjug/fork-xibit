# Environment Variables - Aligned with Codebase Conventions

## ✅ Changes Made

All environment variables now follow the codebase conventions:
- Constants exported from `src/constants/` files
- Naming pattern: `SERVICE_NAME_API_KEY` or `SERVICE_NAME_URL`
- Default values provided where appropriate

## 📋 Environment Variables

### OpenAI (`constants/openai.ts`)
```env
OPENAI_API_KEY=sk-...                    # Required
OPENAI_MODEL=gpt-4o-mini                  # Optional, defaults to gpt-4o-mini
OPENAI_BASE_URL=https://api.openai.com/v1 # Optional, defaults to OpenAI API
```

### Grok (`constants/grok.ts`)
```env
GROK_API_KEY=...                         # Required
GROK_BASE_URL=https://api.x.ai/v1        # Required (no default)
GROK_MODEL=grok-vision-beta               # Optional, defaults to grok-vision-beta
```

### Bing Visual Search (`constants/bing.ts`)
```env
BING_VISUAL_SEARCH_KEY=...               # Required
BING_VISUAL_SEARCH_ENDPOINT=...          # Optional, defaults to Bing API endpoint
```

### Reverse Search (`constants/reverseSearch.ts`)
```env
REVERSE_SEARCH_DOMAIN_WHITELIST=vitruveo.com,xibit.app,cdn.yourdomain.com
REVERSE_SEARCH_HIGHRISK_DOMAINS=shutterstock.com,adobe.com,gettyimages.com
```

### Embeddings (direct env var - feature flag)
```env
EMBEDDINGS_ENABLED=true                   # Feature flag, defaults to false
```

## 🔧 HTTP Client Pattern

The codebase uses:
- **Native `fetch`** (Node 18+) - Used in new submission helper code
- **`axios`** - Used in existing workers (grid, video) for arraybuffer/stream responses

For consistency, the new OpenAI/Grok clients use native `fetch` since:
1. Node 18+ has native fetch
2. Simpler for JSON responses
3. No additional dependency

If you prefer `axios` for consistency, we can switch - just let me know!

## 📝 Files Updated

### Constants Files Created
- `studio-worker/src/constants/openai.ts`
- `studio-worker/src/constants/grok.ts`
- `studio-worker/src/constants/bing.ts`
- `studio-worker/src/constants/reverseSearch.ts`

### Files Updated
- `studio-worker/src/services/openai/client.ts` - Uses constants
- `studio-worker/src/services/grok/client.ts` - Uses constants
- `studio-worker/src/workers/submissionHelper/steps/reverseSearch/providers/bing.ts` - Uses constants
- `studio-worker/src/workers/submissionHelper/steps/reverseSearch.ts` - Uses constants
- `studio-worker/src/constants/index.ts` - Exports new constants

## ✅ Alignment with Existing Patterns

Matches existing patterns:
- `MAIL_SENDGRID_API_KEY` → `OPENAI_API_KEY`, `GROK_API_KEY`
- `AWS_ACCESS_KEY_ID` → `BING_VISUAL_SEARCH_KEY`
- `VITRUVEO_URL` → `OPENAI_BASE_URL`, `GROK_BASE_URL`
- Constants exported from `constants/` directory
- Default values provided where safe


