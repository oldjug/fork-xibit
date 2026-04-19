-- Function for pgvector similarity search
create or replace function public.match_art_image_index(
  query_embedding vector(512),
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


