# Art Submission Pipeline - Setup Guide

## Overview

This document describes the setup for Chunks 0-3 of the art submission pipeline system.

## Chunks Completed

✅ **Chunk 0**: Folder structure created
✅ **Chunk 1**: Supabase schema migrations
✅ **Chunk 2**: RabbitMQ worker setup
✅ **Chunk 3**: Submission API endpoint

## Prerequisites

1. **Supabase Project**
   - Create a Supabase project at https://supabase.com
   - Enable the `vector` extension (for pgvector)
   - Get your project URL and service role key

2. **RabbitMQ**
   - RabbitMQ should be running (already configured in your docker-compose)
   - Default connection: `amqp://admin:password@localhost:5672`

## Environment Variables

### studio-worker/.env

```env
# Supabase (REQUIRED - service role key for worker)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...

# RabbitMQ
RABBITMQ_URL=amqp://admin:password@localhost:5672
```

⚠️ **Important**: The `SUPABASE_SERVICE_ROLE_KEY` is a service role key that bypasses RLS. Never expose this to web clients.

### studio-web/.env.local

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key
RABBITMQ_URL=amqp://admin:password@localhost:5672
```

## Installation

### 1. Install Dependencies

```bash
# studio-worker
cd studio-worker
npm install

# studio-web
cd studio-web
npm install
```

### 2. Run Supabase Migrations

Apply the migration file to your Supabase project:

```bash
# Using Supabase CLI (recommended)
supabase db push

# Or manually run the SQL in Supabase Dashboard:
# supabase/migrations/001_art_submissions_schema.sql
```

The migration creates:
- `art_submissions` - Main submission table
- `art_submission_events` - Audit log
- `art_blacklist` - Blacklisted images
- `art_image_index` - Image embeddings for uniqueness
- `art_notifications` - Notification tracking

### 3. Start the Worker

```bash
cd studio-worker
npm run dev submissionHelper

# Or start all workers:
npm run dev
```

### 4. Start studio-web

```bash
cd studio-web
npm run dev
```

## Testing

### Test the API Endpoint

```bash
curl -X POST http://localhost:3000/api/submissions/create \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "image_url": "https://example.com/image.jpg",
    "result_destination": {
      "type": "webhook",
      "url": "https://your-webhook.com/callback"
    }
  }'
```

Expected response:
```json
{
  "submissionId": "uuid-here",
  "status": "RECEIVED"
}
```

### Verify Worker is Processing

Check the worker logs - you should see:
```
workers:submissionHelper Received submissionId: <uuid>
```

## File Structure

```
studio-worker/
├── src/
│   ├── workers/
│   │   └── submissionHelper/
│   │       ├── index.ts          # Worker entrypoint
│   │       └── types.ts          # Type definitions
│   └── services/
│       └── supabase/
│           └── index.ts          # Supabase client

studio-web/
├── src/
│   ├── app/
│   │   └── api/
│   │       └── submissions/
│   │           └── create/
│   │               └── route.ts  # POST endpoint
│   └── services/
│       ├── supabase/
│       │   └── index.ts          # Supabase client
│       └── rabbitmq/
│           └── index.ts          # RabbitMQ client

supabase/
└── migrations/
    └── 001_art_submissions_schema.sql

shared/
└── types/
    └── submissions.ts            # Shared TypeScript types
```

## Next Steps (Chunks 4-10)

The following chunks will implement the pipeline steps:

- **Chunk 4**: Blur detection
- **Chunk 5**: Resolution check + AI enhancement
- **Chunk 6**: Color analysis
- **Chunk 7**: Reverse image search (stolen check)
- **Chunk 8**: Uniqueness scoring
- **Chunk 9**: LLM metadata generation
- **Chunk 10**: Result routing

## Notes

1. **Authentication**: The API route currently uses JWT token decoding. You may need to adjust the `getUserIdFromRequest` function in `studio-web/src/app/api/submissions/create/route.ts` to match your exact auth system.

2. **Service Role Key**: The API route uses the service role key for Supabase operations. This bypasses RLS, which is appropriate for server-side operations.

3. **RabbitMQ**: The worker consumes from the `submission.helper.pipeline` queue. Make sure RabbitMQ is running before starting the worker.

4. **Row Level Security**: RLS policies are set up so users can only read their own submissions. Service role operations bypass RLS.

## Troubleshooting

### Worker not receiving messages
- Check RabbitMQ is running: `docker ps`
- Verify queue exists: Check RabbitMQ management UI
- Check worker logs for connection errors

### Supabase connection errors
- Verify environment variables are set correctly
- Check Supabase project is active
- Ensure service role key has correct permissions

### API returns 401
- Verify JWT token is valid
- Check token includes `user_id` in payload
- Ensure Authorization header format: `Bearer <token>`

