-- Enable pgvector (for uniqueness embeddings)
create extension if not exists vector;

-- Main submission table
create table if not exists public.art_submissions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  source_image_url text not null,
  processed_image_url text,

  status text not null default 'RECEIVED',
  -- RECEIVED|PROCESSING|NEEDS_FIX_BLUR|NEEDS_FIX_RESOLUTION|NEEDS_REVIEW_STOLEN|BLACKLISTED|READY|FAILED

  width int,
  height int,
  sharpness_score numeric,
  is_blurry boolean,
  too_small boolean,

  stolen_decision text,      -- CLEAN|NEEDS_REVIEW|STOLEN_LIKELY
  stolen_confidence numeric,
  reverse_search jsonb,

  uniqueness_score int,
  uniqueness jsonb,

  color jsonb,

  listing_metadata jsonb,
  critique jsonb,

  enhancement jsonb,

  result_destination jsonb,

  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Event log
create table if not exists public.art_submission_events (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete cascade,
  event_type text not null,
  payload jsonb,
  created_at timestamptz default now()
);

-- Blacklist
create table if not exists public.art_blacklist (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete set null,
  image_sha256 text,
  reason text not null,
  evidence jsonb,
  created_at timestamptz default now()
);

-- Image index (uniqueness)
create table if not exists public.art_image_index (
  image_id uuid primary key default gen_random_uuid(),
  submission_id uuid references public.art_submissions(id) on delete cascade,
  phash text,
  embedding vector(512),
  width int,
  height int,
  created_at timestamptz default now()
);

create index if not exists art_image_index_embedding_idx
  on public.art_image_index using ivfflat (embedding vector_cosine_ops) with (lists = 100);

-- Notifications
create table if not exists public.art_notifications (
  id bigserial primary key,
  submission_id uuid references public.art_submissions(id) on delete cascade,
  user_id uuid not null,
  channel text not null,          -- platform|email|onchain
  payload jsonb not null,
  sent boolean default false,
  error text,
  created_at timestamptz default now(),
  sent_at timestamptz
);

-- updated_at trigger
create or replace function public.set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists art_submissions_set_updated_at on public.art_submissions;
create trigger art_submissions_set_updated_at
before update on public.art_submissions
for each row execute function public.set_updated_at();


