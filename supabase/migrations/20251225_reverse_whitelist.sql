-- Artist-owned whitelist for reverse search domains
create table if not exists public.artist_whitelist_domains (
  id bigserial primary key,
  user_id uuid not null,
  domain text not null,
  created_at timestamptz default now(),
  unique(user_id, domain)
);

create index if not exists artist_whitelist_domains_user_id_idx on public.artist_whitelist_domains(user_id);


