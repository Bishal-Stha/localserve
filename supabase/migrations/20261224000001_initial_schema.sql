-- LocalServe initial schema: enums, tables, indexes, triggers, RLS, storage, and helpers

-- ---------------------------------------------------------------------------
-- Extensions
-- ---------------------------------------------------------------------------
create extension if not exists "pgcrypto";

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------
do $$ begin
  create type public.user_role as enum ('admin', 'staff');
exception when duplicate_object then null;
end $$;

do $$ begin
  create type public.fulfilment_type as enum ('pickup', 'delivery');
exception when duplicate_object then null;
end $$;

do $$ begin
  create type public.order_status as enum (
    'pending',
    'confirmed',
    'preparing',
    'ready',
    'completed',
    'cancelled'
  );
exception when duplicate_object then null;
end $$;

-- ---------------------------------------------------------------------------
-- Utility functions
-- ---------------------------------------------------------------------------
create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create sequence if not exists public.order_ref_seq start 1;

create or replace function public.generate_order_reference_code()
returns text
language plpgsql
set search_path = public
as $$
begin
  return 'LS-' || to_char(now() at time zone 'Asia/Kathmandu', 'YYYY') || '-' || lpad(nextval('public.order_ref_seq')::text, 6, '0');
end;
$$;

-- ---------------------------------------------------------------------------
-- Tables
-- ---------------------------------------------------------------------------
create table if not exists public.business_settings (
  id uuid primary key default gen_random_uuid(),
  business_name text not null,
  tagline text not null default '',
  description text not null default '',
  logo_url text,
  primary_phone text not null default '',
  whatsapp_number text not null default '',
  email text,
  currency_code text not null default 'NPR',
  default_delivery_fee_npr integer not null default 0 check (default_delivery_fee_npr >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.branches (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  address text not null,
  phone text not null,
  whatsapp_number text not null,
  opening_time time not null default '08:00:00',
  closing_time time not null default '20:00:00',
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  role public.user_role not null default 'staff',
  branch_id uuid references public.branches(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  description text,
  sort_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.categories(id) on delete restrict,
  name text not null,
  slug text not null unique,
  description text not null default '',
  -- Stored in whole Nepalese Rupees (NPR) consistently across the app.
  price_npr integer not null check (price_npr >= 0),
  compare_at_price_npr integer check (compare_at_price_npr is null or compare_at_price_npr >= 0),
  image_url text,
  is_available boolean not null default true,
  is_featured boolean not null default false,
  -- NULL means the item is not stock-tracked.
  stock_quantity integer check (stock_quantity is null or stock_quantity >= 0),
  preparation_minutes integer check (preparation_minutes is null or preparation_minutes >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  reference_code text not null unique default public.generate_order_reference_code(),
  customer_name text not null,
  customer_phone text not null,
  branch_id uuid not null references public.branches(id) on delete restrict,
  fulfilment_type public.fulfilment_type not null,
  delivery_address text,
  requested_for timestamptz,
  status public.order_status not null default 'pending',
  subtotal_npr integer not null check (subtotal_npr >= 0),
  delivery_fee_npr integer not null default 0 check (delivery_fee_npr >= 0),
  total_npr integer not null check (total_npr >= 0),
  customer_note text,
  admin_note text,
  idempotency_key text unique,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint delivery_address_required_for_delivery check (
    fulfilment_type <> 'delivery' or (delivery_address is not null and btrim(delivery_address) <> '')
  )
);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid not null references public.products(id) on delete restrict,
  product_name_snapshot text not null,
  unit_price_npr integer not null check (unit_price_npr >= 0),
  quantity integer not null check (quantity > 0),
  line_total_npr integer not null check (line_total_npr >= 0),
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- Indexes
-- ---------------------------------------------------------------------------
create index if not exists idx_categories_sort_order on public.categories(sort_order);
create index if not exists idx_products_category_id on public.products(category_id);
create index if not exists idx_products_available_featured on public.products(is_available, is_featured);
create index if not exists idx_orders_branch_status_created on public.orders(branch_id, status, created_at desc);
create index if not exists idx_orders_created_at on public.orders(created_at desc);
create index if not exists idx_order_items_order_id on public.order_items(order_id);
create index if not exists idx_order_items_product_id on public.order_items(product_id);

-- ---------------------------------------------------------------------------
-- Updated-at triggers
-- ---------------------------------------------------------------------------
drop trigger if exists trg_business_settings_updated_at on public.business_settings;
create trigger trg_business_settings_updated_at
  before update on public.business_settings
  for each row execute function public.set_updated_at();

drop trigger if exists trg_branches_updated_at on public.branches;
create trigger trg_branches_updated_at
  before update on public.branches
  for each row execute function public.set_updated_at();

drop trigger if exists trg_profiles_updated_at on public.profiles;
create trigger trg_profiles_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

drop trigger if exists trg_categories_updated_at on public.categories;
create trigger trg_categories_updated_at
  before update on public.categories
  for each row execute function public.set_updated_at();

drop trigger if exists trg_products_updated_at on public.products;
create trigger trg_products_updated_at
  before update on public.products
  for each row execute function public.set_updated_at();

drop trigger if exists trg_orders_updated_at on public.orders;
create trigger trg_orders_updated_at
  before update on public.orders
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Auth helper functions (for RLS)
-- ---------------------------------------------------------------------------
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where id = auth.uid()
      and role = 'admin'
  );
$$;

create or replace function public.is_staff_for_branch(target_branch_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where id = auth.uid()
      and role = 'staff'
      and branch_id = target_branch_id
  );
$$;

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    'staff'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------
alter table public.business_settings enable row level security;
alter table public.branches enable row level security;
alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

-- business_settings
create policy "Public can read business settings"
  on public.business_settings for select
  using (true);

create policy "Admins can manage business settings"
  on public.business_settings for all
  using (public.is_admin())
  with check (public.is_admin());

-- branches
create policy "Public can read active branches"
  on public.branches for select
  using (is_active = true);

create policy "Admins can manage branches"
  on public.branches for all
  using (public.is_admin())
  with check (public.is_admin());

create policy "Staff can read assigned branch"
  on public.branches for select
  using (public.is_staff_for_branch(id));

-- profiles
create policy "Users can read own profile"
  on public.profiles for select
  using (auth.uid() = id);

create policy "Admins can manage profiles"
  on public.profiles for all
  using (public.is_admin())
  with check (public.is_admin());

-- categories
create policy "Public can read active categories"
  on public.categories for select
  using (is_active = true);

create policy "Admins can manage categories"
  on public.categories for all
  using (public.is_admin())
  with check (public.is_admin());

create policy "Staff can read all categories"
  on public.categories for select
  using (exists (
    select 1 from public.profiles where id = auth.uid() and role = 'staff'
  ));

-- products
create policy "Public can read available products"
  on public.products for select
  using (is_available = true);

create policy "Admins can manage products"
  on public.products for all
  using (public.is_admin())
  with check (public.is_admin());

create policy "Staff can read all products"
  on public.products for select
  using (exists (
    select 1 from public.profiles where id = auth.uid() and role = 'staff'
  ));

-- orders (public creates orders through validated server endpoint only)
create policy "Admins can manage orders"
  on public.orders for all
  using (public.is_admin())
  with check (public.is_admin());

create policy "Staff can read branch orders"
  on public.orders for select
  using (public.is_staff_for_branch(branch_id));

create policy "Staff can update branch orders"
  on public.orders for update
  using (public.is_staff_for_branch(branch_id))
  with check (public.is_staff_for_branch(branch_id));

-- order_items
create policy "Admins can manage order items"
  on public.order_items for all
  using (public.is_admin())
  with check (public.is_admin());

create policy "Staff can read branch order items"
  on public.order_items for select
  using (exists (
    select 1
    from public.orders o
    where o.id = order_items.order_id
      and public.is_staff_for_branch(o.branch_id)
  ));

-- ---------------------------------------------------------------------------
-- Storage bucket for product images
-- ---------------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'product-images',
  'product-images',
  true,
  5242880,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public can read product images" on storage.objects;
create policy "Public can read product images"
  on storage.objects for select
  using (bucket_id = 'product-images');

drop policy if exists "Admins can upload product images" on storage.objects;
create policy "Admins can upload product images"
  on storage.objects for insert
  with check (bucket_id = 'product-images' and public.is_admin());

drop policy if exists "Admins can update product images" on storage.objects;
create policy "Admins can update product images"
  on storage.objects for update
  using (bucket_id = 'product-images' and public.is_admin())
  with check (bucket_id = 'product-images' and public.is_admin());

drop policy if exists "Admins can delete product images" on storage.objects;
create policy "Admins can delete product images"
  on storage.objects for delete
  using (bucket_id = 'product-images' and public.is_admin());
