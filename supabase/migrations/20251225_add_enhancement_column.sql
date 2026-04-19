-- Add enhancement column if missing (already exists in main migration, but safe to run)
alter table public.art_submissions
add column if not exists enhancement jsonb;


