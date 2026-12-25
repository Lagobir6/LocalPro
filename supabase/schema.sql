-- LocalPro: secure request inbox for Supabase
-- Run this in Supabase SQL Editor for a new project.

create extension if not exists pgcrypto;

create table if not exists public.service_requests (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(trim(name)) between 2 and 80),
  phone text not null check (char_length(trim(phone)) between 6 and 30),
  city text not null check (char_length(trim(city)) between 2 and 80),
  service text not null check (char_length(trim(service)) between 2 and 120),
  details text not null default '' check (char_length(details) <= 1200),
  consent boolean not null default false check (consent = true),
  status text not null default 'جديد'
    check (status in ('جديد', 'قيد المتابعة', 'مكتمل')),
  created_at timestamptz not null default now()
);

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.service_requests enable row level security;
alter table public.admin_users enable row level security;

-- Visitors may submit a request, but cannot read, change, or delete requests.
drop policy if exists "Public can submit service requests" on public.service_requests;
create policy "Public can submit service requests"
on public.service_requests
for insert
to anon, authenticated
with check (
  consent = true
  and char_length(trim(name)) between 2 and 80
  and char_length(trim(phone)) between 6 and 30
  and char_length(trim(city)) between 2 and 80
  and char_length(trim(service)) between 2 and 120
  and char_length(details) <= 1200
  and status = 'جديد'
);

-- Only user IDs explicitly added to admin_users can view/manage requests.
drop policy if exists "Admins can read service requests" on public.service_requests;
create policy "Admins can read service requests"
on public.service_requests
for select
to authenticated
using (
  exists (
    select 1 from public.admin_users
    where admin_users.user_id = (select auth.uid())
  )
);

drop policy if exists "Admins can update service requests" on public.service_requests;
create policy "Admins can update service requests"
on public.service_requests
for update
to authenticated
using (
  exists (
    select 1 from public.admin_users
    where admin_users.user_id = (select auth.uid())
  )
)
with check (
  exists (
    select 1 from public.admin_users
    where admin_users.user_id = (select auth.uid())
  )
);

drop policy if exists "Admins can delete service requests" on public.service_requests;
create policy "Admins can delete service requests"
on public.service_requests
for delete
to authenticated
using (
  exists (
    select 1 from public.admin_users
    where admin_users.user_id = (select auth.uid())
  )
);

drop policy if exists "Admins can read their own admin record" on public.admin_users;
create policy "Admins can read their own admin record"
on public.admin_users
for select
to authenticated
using (user_id = (select auth.uid()));

grant usage on schema public to anon, authenticated;
revoke all on public.service_requests from anon, authenticated;
grant insert on public.service_requests to anon, authenticated;
grant select, update, delete on public.service_requests to authenticated;
revoke all on public.admin_users from anon, authenticated;
grant select on public.admin_users to authenticated;

-- After creating your Supabase Auth user, register that user's UUID as an admin:
-- insert into public.admin_users (user_id)
-- values ('PASTE_AUTH_USER_UUID_HERE');
