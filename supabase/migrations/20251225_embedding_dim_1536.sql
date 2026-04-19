-- Drop index first
drop index if exists public.art_image_index_embedding_idx;

-- Change vector dimension
alter table public.art_image_index
  alter column embedding type vector(1536);

-- Recreate index
create index if not exists art_image_index_embedding_idx
  on public.art_image_index using ivfflat (embedding vector_cosine_ops) with (lists = 100);

-- Recreate match function with new dimension
create or replace function public.match_art_image_index(
  query_embedding vector(1536),
  match_count int default 5
)
returns table (
  submission_id uuid,
  image_id uuid,
  similarity float
)
language sql stable
as $$
  select
    submission_id,
    image_id,
    1 - (embedding <=> query_embedding) as similarity
  from public.art_image_index
  where embedding is not null
  order by embedding <=> query_embedding
  limit match_count;
$$;


