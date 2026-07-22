-- Blooming Beauty: complete Supabase setup for a NEW project.
-- Run this entire file once in Supabase > SQL Editor.

create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name_ar text not null,
  name_en text not null default '',
  name_ku text not null default '',
  description_ar text not null default '',
  description_en text not null default '',
  description_ku text not null default '',
  category text not null default 'all',
  price numeric(12,2) not null default 0 check (price >= 0),
  stock integer not null default 0 check (stock >= 0),
  badge_ar text not null default '',
  badge_en text not null default '',
  badge_ku text not null default '',
  visible boolean not null default true,
  featured boolean not null default false,
  sort_order integer not null default 0,
  images text[] not null default array[]::text[],
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Safe Kurdish-language upgrade for projects that already ran an older setup file.
alter table public.products add column if not exists name_ku text not null default '';
alter table public.products add column if not exists description_ku text not null default '';
alter table public.products add column if not exists badge_ku text not null default '';

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  customer_phone text not null,
  customer_address text not null default '',
  items jsonb not null default '[]'::jsonb,
  total numeric(12,2) not null default 0 check (total >= 0),
  status text not null default 'new' check (status in ('new','confirmed','completed','cancelled')),
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.site_config (
  id integer primary key check (id = 1),
  config jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

insert into public.site_config (id, config)
values (1, '{}'::jsonb)
on conflict (id) do nothing;

alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.site_config enable row level security;

drop policy if exists "public read visible products" on public.products;
create policy "public read visible products"
on public.products for select
to anon, authenticated
using (visible = true or auth.role() = 'authenticated');

drop policy if exists "authenticated insert products" on public.products;
create policy "authenticated insert products"
on public.products for insert
to authenticated
with check (true);

drop policy if exists "authenticated update products" on public.products;
create policy "authenticated update products"
on public.products for update
to authenticated
using (true)
with check (true);

drop policy if exists "authenticated delete products" on public.products;
create policy "authenticated delete products"
on public.products for delete
to authenticated
using (true);

drop policy if exists "public create orders" on public.orders;
create policy "public create orders"
on public.orders for insert
to anon, authenticated
with check (
  status = 'new'
  and total >= 0
  and jsonb_typeof(items) = 'array'
  and char_length(customer_name) between 1 and 120
  and char_length(customer_phone) between 3 and 40
  and char_length(customer_address) <= 300
  and char_length(notes) <= 500
);

drop policy if exists "authenticated read orders" on public.orders;
create policy "authenticated read orders"
on public.orders for select
to authenticated
using (true);

drop policy if exists "authenticated update orders" on public.orders;
create policy "authenticated update orders"
on public.orders for update
to authenticated
using (true)
with check (status in ('new','confirmed','completed','cancelled'));

drop policy if exists "authenticated delete orders" on public.orders;
create policy "authenticated delete orders"
on public.orders for delete
to authenticated
using (true);

drop policy if exists "public read site config" on public.site_config;
create policy "public read site config"
on public.site_config for select
to anon, authenticated
using (id = 1);

drop policy if exists "authenticated save site config" on public.site_config;
create policy "authenticated save site config"
on public.site_config for all
to authenticated
using (id = 1)
with check (id = 1);

grant usage on schema public to anon, authenticated;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
grant insert on public.orders to anon, authenticated;
grant select, update, delete on public.orders to authenticated;
grant select on public.site_config to anon, authenticated;
grant insert, update on public.site_config to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'blooming-beauty-media',
  'blooming-beauty-media',
  true,
  52428800,
  array['image/jpeg','image/png','image/webp','image/gif','video/mp4','video/webm']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "public view blooming beauty media" on storage.objects;
create policy "public view blooming beauty media"
on storage.objects for select
to public
using (bucket_id = 'blooming-beauty-media');

drop policy if exists "authenticated upload blooming beauty media" on storage.objects;
create policy "authenticated upload blooming beauty media"
on storage.objects for insert
to authenticated
with check (bucket_id = 'blooming-beauty-media');

drop policy if exists "authenticated update blooming beauty media" on storage.objects;
create policy "authenticated update blooming beauty media"
on storage.objects for update
to authenticated
using (bucket_id = 'blooming-beauty-media')
with check (bucket_id = 'blooming-beauty-media');

drop policy if exists "authenticated delete blooming beauty media" on storage.objects;
create policy "authenticated delete blooming beauty media"
on storage.objects for delete
to authenticated
using (bucket_id = 'blooming-beauty-media');

create index if not exists products_visible_sort_idx
on public.products (visible, sort_order);

create index if not exists orders_created_at_idx
on public.orders (created_at desc);
