-- Bordir Lead CRM schema v1
create extension if not exists pgcrypto;
create extension if not exists pg_trgm;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text,
  role text not null default 'caller' check (role in ('admin','caller')),
  phone text,
  created_at timestamptz not null default now()
);

create table if not exists public.businesses (
  id uuid primary key default gen_random_uuid(),
  place_id text unique,
  name text not null,
  keyword_match text,
  segment text default 'jasa_bordir',
  categories text[] default '{}',
  address text,
  city text,
  province text,
  postal_code text,
  latitude double precision,
  longitude double precision,
  maps_url text,
  phone_raw text,
  phone_normalized text,
  whatsapp_link text,
  website text,
  email_public text,
  instagram text,
  facebook text,
  tiktok text,
  rating numeric(2,1),
  review_count integer default 0,
  price_level text,
  opening_hours jsonb,
  image_urls text[] default '{}',
  services text[] default '{}',
  description text,
  priority_score integer default 0,
  status text not null default 'belum_dihubungi'
    check (status in ('belum_dihubungi','sudah_dihubungi','follow_up','prospek','closing','tidak_tertarik','nomor_tidak_aktif')),
  assigned_to uuid references public.profiles(id) on delete set null,
  notes text,
  next_follow_up date,
  source text,
  collected_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.call_logs (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete set null,
  result text,
  notes text,
  next_follow_up date,
  created_at timestamptz not null default now()
);

create index if not exists businesses_city_idx on public.businesses(city);
create index if not exists businesses_status_idx on public.businesses(status);
create index if not exists businesses_assigned_idx on public.businesses(assigned_to);
create index if not exists businesses_priority_idx on public.businesses(priority_score desc);
create index if not exists businesses_phone_idx on public.businesses(phone_normalized);
create index if not exists businesses_name_trgm_idx on public.businesses using gin (name gin_trgm_ops);
create index if not exists call_logs_business_idx on public.call_logs(business_id, created_at desc);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists businesses_set_updated_at on public.businesses;
create trigger businesses_set_updated_at
before update on public.businesses
for each row execute function public.set_updated_at();

alter table public.profiles enable row level security;
alter table public.businesses enable row level security;
alter table public.call_logs enable row level security;

drop policy if exists "profiles read authenticated" on public.profiles;
create policy "profiles read authenticated" on public.profiles
  for select to authenticated using (true);

drop policy if exists "profiles update own" on public.profiles;
create policy "profiles update own" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "businesses read authenticated" on public.businesses;
create policy "businesses read authenticated" on public.businesses
  for select to authenticated using (true);

drop policy if exists "businesses update authenticated" on public.businesses;
create policy "businesses update authenticated" on public.businesses
  for update to authenticated using (true) with check (true);

drop policy if exists "call logs read authenticated" on public.call_logs;
create policy "call logs read authenticated" on public.call_logs
  for select to authenticated using (true);

drop policy if exists "call logs insert authenticated" on public.call_logs;
create policy "call logs insert authenticated" on public.call_logs
  for insert to authenticated with check (true);
