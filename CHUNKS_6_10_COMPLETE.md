# Chunks 6-10 Implementation Complete

## ✅ CHUNK 6 - Reverse Search Safety + Per-User Whitelist

### Implemented
- ✅ `artist_whitelist_domains` table for per-user domain whitelisting
- ✅ User whitelist lookup function
- ✅ Merged whitelist (global + per-user)
- ✅ Evidence scoring with domain risk weights
- ✅ Safer decision policy (risk-based instead of count-only)

### Files Created
- `supabase/migrations/20251225_reverse_whitelist.sql`

### Files Updated
- `studio-worker/src/workers/submissionHelper/steps/reverseSearch.ts`
  - Added `getUserWhitelistDomains()` helper
  - Added `domainRiskWeight()` function
  - Updated decision logic to use risk scoring
  - Merged whitelist includes user-specific domains

### Decision Policy
- **Risk >= 6**: `STOLEN_LIKELY` (confidence 0.85)
- **Risk >= 3**: `NEEDS_REVIEW` (confidence 0.65)
- **Risk < 3**: `CLEAN` (confidence 0.15)

### Risk Weights
- High-risk stock sites: 3.0
- Social media sites: 1.5
- Generic domains: 1.0

## ✅ CHUNK 7 - Real Uniqueness with pgvector

### Implemented
- ✅ OpenAI embeddings service (`services/openai/embeddings.ts`)
- ✅ Caption-based embedding generation (vision model → caption → text embedding)
- ✅ pgvector similarity search via RPC function
- ✅ Full uniqueness scoring loop

### Files Created
- `studio-worker/src/services/openai/embeddings.ts`

### Files Updated
- `studio-worker/src/services/openai/index.ts` - Exported embeddings
- `studio-worker/src/workers/submissionHelper/steps/uniqueness.ts`
  - Replaced stub with real implementation
  - Caption generation via vision model
  - Text embedding of caption
  - pgvector similarity search
  - Proper score calculation

### How It Works
1. Generate dense caption from image using OpenAI vision
2. Embed caption text using `text-embedding-3-large`
3. Store embedding in `art_image_index`
4. Query pgvector for top 5 similar submissions
5. Calculate uniqueness score from max similarity

### Score Mapping
- pHash near-duplicate: score ≤ 5
- High similarity (embedding): score = `cosineToUniqueness(maxSim)`
- Unique: score approaches 100

## ✅ CHUNK 8 - AI Enhanced Size (Auto-Upscale)

### Implemented
- ✅ Enhanced `maybeEnhanceResolution()` function
- ✅ Proper pipeline integration
- ✅ Enhancement metadata tracking
- ✅ Event logging

### Files Updated
- `studio-worker/src/workers/submissionHelper/steps/enhance.ts`
  - Renamed from `enhanceImage()` to `maybeEnhanceResolution()`
  - Returns `null` if conditions not met
  - Updates Supabase directly
  - Logs enhancement event

- `studio-worker/src/workers/submissionHelper/pipeline.ts`
  - Calls enhancement before blocking on resolution
  - Reloads submission after enhancement
  - Only blocks on resolution if enhancement not applied

### Enhancement Metadata
```json
{
  "ai_enhanced_size": true,
  "type": "upscale",
  "factor": 2.0,
  "model": "studio-upscaler-v1",
  "studio_only_applied": true,
  "original_width": 1500,
  "original_height": 1500,
  "at": "2025-01-01T00:00:00Z"
}
```

## ✅ CHUNK 9 - Robust Result Routing (Retries + Idempotency)

### Implemented
- ✅ Exponential backoff retry logic
- ✅ Retry on transient errors (429, 5xx)
- ✅ Idempotency headers (`X-Submission-Id`, `X-Event-Id`)
- ✅ Better error logging

### Files Updated
- `studio-worker/src/workers/submissionHelper/steps/routeResults.ts`
  - Added `sleep()` helper
  - Added `postWithRetry()` function
  - Added idempotency headers
  - Improved error handling

### Retry Logic
- **Retries**: 3 attempts
- **Backoff**: 500ms, 1000ms, 2000ms (exponential)
- **Retry on**: 429, 500, 502, 503, 504
- **Headers**: `X-Submission-Id`, `X-Event-Id` for idempotency

## ✅ CHUNK 10 - Review UI Hook (studio-web)

### Implemented
- ✅ GET `/api/submissions/[id]` endpoint
- ✅ User authentication via JWT
- ✅ Canonical JSON response
- ✅ Includes full audit trail (events)

### Files Created
- `studio-web/src/app/api/submissions/[id]/route.ts`

### Response Format
```json
{
  "submission_id": "uuid",
  "user_id": "uuid",
  "status": "READY",
  "source_image_url": "...",
  "processed_image_url": "...",
  "quality": { ... },
  "stolen": { ... },
  "uniqueness": { ... },
  "color": { ... },
  "listing_metadata": { ... },
  "critique": { ... },
  "enhancement": { ... },
  "result_destination": { ... },
  "created_at": "...",
  "updated_at": "...",
  "events": [ ... ]
}
```

### Security
- Requires JWT authentication
- Users can only access their own submissions
- Service role key for server-side Supabase access

## 📋 Environment Variables

### New/Updated
```env
# Embeddings (CHUNK 7)
EMBEDDINGS_ENABLED=true  # Enable caption-based embeddings

# OpenAI (already configured)
OPENAI_API_KEY=sk-...
OPENAI_MODEL=gpt-4o-mini
OPENAI_BASE_URL=https://api.openai.com/v1
```

## 🧪 Testing

### Test Per-User Whitelist
1. Add domain to `artist_whitelist_domains` for a user
2. Submit image that matches that domain
3. Verify it's not flagged as suspicious

### Test Evidence Scoring
1. Submit image matching high-risk domain
2. Verify risk score >= 6 → `STOLEN_LIKELY`
3. Submit image matching social media
4. Verify risk score 3-6 → `NEEDS_REVIEW`

### Test Uniqueness
1. Enable `EMBEDDINGS_ENABLED=true`
2. Submit image
3. Verify caption generated and embedding stored
4. Verify uniqueness score calculated from pgvector matches

### Test Auto-Upscale
1. Submit small image with `enhancement: { auto_upscale: true }` and `submission_context: 'STUDIO'`
2. Verify enhancement applied
3. Verify pipeline continues (doesn't block on resolution)

### Test Webhook Retries
1. Configure webhook that returns 500
2. Submit image
3. Verify 3 retry attempts logged in events
4. Verify final failure logged

### Test Review Endpoint
```bash
curl -X GET http://localhost:3000/api/submissions/{id} \
  -H "Authorization: Bearer {jwt_token}"
```

## 🔧 Remaining TODOs

1. **AI Upscaling Service** - Replace sharp resize with actual AI upscaling
2. **Storage Upload** - Upload enhanced images to S3 and return URL
3. **CLIP Embeddings** - Optional: Replace caption-based with visual CLIP embeddings for pure visual uniqueness
4. **Email Notifications** - Wire mail worker to process `art_notifications`
5. **On-chain Notices** - Wire MessageClient/BlockList contracts

## 📝 Notes

- **Safety First**: Decision policy defaults to `NEEDS_REVIEW` unless evidence is strong (risk >= 6)
- **Per-User Whitelist**: Creators can whitelist their own portfolio domains
- **Caption-Based Embeddings**: Semantic uniqueness (good for "ship now", CLIP later for visual-only)
- **Retry Logic**: Webhooks are now resilient to transient failures
- **Review Endpoint**: Full audit trail available for dispute resolution


