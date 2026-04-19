-- Add idempotency key for duplicate submission prevention
alter table public.art_submissions
add column if not exists idempotency_key text;

create unique index if not exists art_submissions_idempotency_key_idx
on public.art_submissions(idempotency_key)
where idempotency_key is not null;


