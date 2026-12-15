create extension if not exists pgcrypto;
create table if not exists public.emotes (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid references auth.users(id) on delete cascade,
 owner_channel text,
 code text not null unique check (code ~ '^[A-Z0-9_]{2,32}$'),
 name text not null check (char_length(name) between 2 and 48),
 image_url text not null,
 sharing_mode text not null default 'universal' check (sharing_mode in ('universal','approved')),
 approved_channels text[] not null default '{}',
 status text not null default 'pending' check (status in ('pending','approved','rejected','removed')),
 created_at timestamptz not null default now()
);
create index if not exists emotes_status_mode_idx on public.emotes(status,sharing_mode);
create index if not exists emotes_owner_idx on public.emotes(owner_id);
alter table public.emotes enable row level security;
create policy "read approved universal emotes" on public.emotes for select using (status='approved' and sharing_mode='universal');
create policy "owners read own emotes" on public.emotes for select to authenticated using (owner_id=auth.uid());
create policy "owners submit emotes for review" on public.emotes for insert to authenticated with check (owner_id=auth.uid() and status='pending');
create policy "owners update own emotes" on public.emotes for update to authenticated using (owner_id=auth.uid()) with check (owner_id=auth.uid());
-- The API uses the service role to enforce approved-channel visibility. Never ship that key to the extension.
