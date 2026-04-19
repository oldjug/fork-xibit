-- Enable pgvector extension for embeddings
create extension if not exists vector;

-- Art submissions table
create table if not exists public.art_submissions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  source_image_url text not null,
  processed_image_url text,

  status text not null default 'RECEIVED', -- RECEIVED|PROCESSING|NEEDS_FIX_BLUR|NEEDS_FIX_RESOLUTION|NEEDS_REVIEW_STOLEN|BLACKLISTED|READY

  -- quality
  width int,
  height int,
  sharpness_score numeric,
  is_blurry boolean,
  too_small boolean,

  -- stolen / reverse search
  stolen_decision text,      -- CLEAN|NEEDS_REVIEW|STOLEN_LIKELY
  stolen_confidence numeric,
  reverse_search jsonb,

  -- uniqueness
  uniqueness_score int,
  uniqueness jsonb,

  -- color
  color jsonb,

  -- listing fields (final)
  listing_metadata jsonb,

  -- enhancement audit
  enhancement jsonb,         -- { ai_enhanced_size: true, factor: 2, model: "...", ... }

  -- where to send final result
  result_destination jsonb,  -- {type:"webhook", url:"...", secret_id:"..."} etc.

  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Art submission events (append-only audit log)
create table if not exists public.art_submission_events (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete cascade,
  event_type text not null,
  payload jsonb,
  created_at timestamptz default now()
);

-- Art blacklist
create table if not exists public.art_blacklist (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete set null,
  image_sha256 text,
  reason text not null,
  evidence jsonb,
  created_at timestamptz default now()
);

-- Art image index (for uniqueness)
create table if not exists public.art_image_index (
  image_id uuid primary key default gen_random_uuid(),
  submission_id uuid references public.art_submissions(id) on delete cascade,
  phash text,                     -- store hex or base64
  embedding vector(512),           -- adjust to your model dims
  width int,
  height int,
  created_at timestamptz default now()
);

-- Create index for vector similarity search
create index if not exists art_image_index_embedding_idx
  on public.art_image_index using ivfflat (embedding vector_cosine_ops) with (lists = 100);

-- Art notifications
create table if not exists public.art_notifications (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete cascade,
  user_id uuid not null,
  channel text not null,           -- platform|email|onchain
  payload jsonb not null,
  sent boolean default false,
  error text,
  created_at timestamptz default now(),
  sent_at timestamptz
);

-- Indexes for performance
create index if not exists art_submissions_user_id_idx on public.art_submissions(user_id);
create index if not exists art_submissions_status_idx on public.art_submissions(status);
create index if not exists art_submission_events_submission_id_idx on public.art_submission_events(submission_id);
create index if not exists art_blacklist_image_sha256_idx on public.art_blacklist(image_sha256);
create index if not exists art_image_index_submission_id_idx on public.art_image_index(submission_id);
create index if not exists art_notifications_user_id_idx on public.art_notifications(user_id);
create index if not exists art_notifications_submission_id_idx on public.art_notifications(submission_id);

-- Function to update updated_at timestamp
create or replace function update_updated_at_column()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

-- Trigger to auto-update updated_at
create trigger update_art_submissions_updated_at
  before update on public.art_submissions
  for each row
  execute function update_updated_at_column();

-- Row Level Security (RLS) policies
alter table public.art_submissions enable row level security;
alter table public.art_submission_events enable row level security;
alter table public.art_notifications enable row level security;

-- Users can read their own submissions
create policy "Users can read their own submissions"
  on public.art_submissions
  for select
  using (auth.uid() = user_id);

-- Users can read their own events
create policy "Users can read their own submission events"
  on public.art_submission_events
  for select
  using (
    exists (
      select 1 from public.art_submissions
      where art_submissions.id = art_submission_events.submission_id
      and art_submissions.user_id = auth.uid()
    )
  );

-- Users can read their own notifications
create policy "Users can read their own notifications"
  on public.art_notifications
  for select
  using (auth.uid() = user_id);

-- Service role can do everything (for workers)
-- Note: Service role bypasses RLS by default, so no policy needed


