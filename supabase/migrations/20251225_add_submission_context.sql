-- Add submission_context column for auto-upscale routing
alter table public.art_submissions
add column if not exists submission_context text default 'STUDIO';


