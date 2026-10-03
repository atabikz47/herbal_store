-- =====================================================================
--  HERBIFY — Supabase schema
--  Run this whole file once in: Supabase Dashboard → SQL Editor → New query
--  Safe to re-run: it uses IF NOT EXISTS / CREATE OR REPLACE everywhere.
-- =====================================================================

create extension if not exists pgcrypto;

-- Older Herbify projects already have these profile columns but may not have
-- the address fields/timestamp used by the current app.
alter table if exists public.profiles
  add column if not exists address text,
  add column if not exists updated_at timestamptz not null default now();

-- Safety check: stop with a clear message if an older, different version of
-- these tables already exists (otherwise "create table if not exists" would
-- silently keep the old shape and later steps would fail).
do $$
begin
  if exists (select 1 from information_schema.tables
             where table_schema = 'public' and table_name = 'products')
     and not exists (select 1 from information_schema.columns
                     where table_schema = 'public' and table_name = 'products'
                       and column_name = 'slug') then
    raise exception 'An older "products" table already exists. Rename or drop it (see README → "Already have tables?"), then run this script again.';
  end if;
  if exists (select 1 from information_schema.tables
             where table_schema = 'public' and table_name = 'orders')
     and not exists (select 1 from information_schema.columns
                     where table_schema = 'public' and table_name = 'orders'
                       and column_name = 'order_number') then
    raise exception 'An older "orders" table already exists. Rename or drop it (see README → "Already have tables?"), then run this script again.';
  end if;
  if exists (select 1 from information_schema.tables
             where table_schema = 'public' and table_name = 'profiles')
     and not exists (select 1 from information_schema.columns
                     where table_schema = 'public' and table_name = 'profiles'
                       and column_name = 'role') then
    raise exception 'An older "profiles" table already exists. Rename or drop it (see README → "Already have tables?"), then run this script again.';
  end if;
end;
$$;

-- ---------------------------------------------------------------------
--  1. PROFILES  (one row per signed-up user; role decides admin access)
-- ---------------------------------------------------------------------
create table if not exists public.profiles (
  id          uuid primary key references auth.users (id) on delete cascade,
  email       text,
  full_name   text check (char_length(full_name) <= 100),
  phone       text check (char_length(phone) <= 20),
  address     text check (char_length(address) <= 300),
  city        text check (char_length(city) <= 60),
  role        text not null default 'customer' check (role in ('customer', 'admin')),
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- Helper used by every security policy. SECURITY DEFINER so it can read
-- profiles without being blocked by the profiles policies themselves.
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and role = 'admin'
  );
$$;

-- Create a profile automatically whenever someone signs up.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, email, full_name, phone)
  values (
    new.id,
    new.email,
    nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''),
    nullif(trim(new.raw_user_meta_data ->> 'phone'), '')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Users who signed up before this script was run also get a profile.
insert into public.profiles (id, email)
select u.id, u.email from auth.users u
on conflict (id) do update set email = coalesce(public.profiles.email, excluded.email);

-- Customers may edit their own name/phone/address but NEVER their role.
create or replace function public.protect_profile_role()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  -- current_user is 'authenticated' for app/API users and 'postgres' in the
  -- SQL editor, so you can still promote an admin from the dashboard.
  if new.role is distinct from old.role
     and current_user in ('authenticated', 'anon')
     and not public.is_admin() then
    raise exception 'Only an admin can change user roles';
  end if;
  if new.email is distinct from old.email
     and current_user in ('authenticated', 'anon') then
    new.email := old.email;  -- email mirrors the login and can't be edited here
  end if;
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists profiles_protect_role on public.profiles;
create trigger profiles_protect_role
  before update on public.profiles
  for each row execute function public.protect_profile_role();

-- ---------------------------------------------------------------------
--  2. CATEGORIES  (parent_id lets "Medicines" hold sub-categories)
-- ---------------------------------------------------------------------
create table if not exists public.categories (
  id          text primary key check (id ~ '^[a-z0-9-]{2,60}$'),
  name        text not null check (char_length(name) between 2 and 60),
  parent_id   text references public.categories (id) on delete set null,
  sort_order  integer not null default 0,
  is_active   boolean not null default true,
  created_at  timestamptz not null default now()
);

-- ---------------------------------------------------------------------
--  3. PRODUCTS
-- ---------------------------------------------------------------------
create table if not exists public.products (
  id             uuid primary key default gen_random_uuid(),
  slug           text not null unique check (slug ~ '^[a-z0-9-]{2,80}$'),
  name           text not null check (char_length(name) between 2 and 120),
  description    text not null default '' check (char_length(description) <= 2000),
  pack_size      text not null default '' check (char_length(pack_size) <= 40),
  category_id    text not null references public.categories (id) on update cascade,
  price          integer check (price is null or price >= 0),          -- PKR. NULL = "price on request"
  compare_at_price integer check (compare_at_price is null or compare_at_price >= 0), -- old price, shows a discount
  stock          integer check (stock is null or stock >= 0),          -- NULL = not tracked
  manufacturer   text check (char_length(manufacturer) <= 80),
  image_url      text check (char_length(image_url) <= 1000),
  is_active      boolean not null default true,
  is_featured    boolean not null default false,
  sort_order     integer not null default 0,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);

create index if not exists products_category_idx on public.products (category_id);
create index if not exists products_active_idx   on public.products (is_active, sort_order);

create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists products_touch on public.products;
create trigger products_touch before update on public.products
  for each row execute function public.touch_updated_at();

-- ---------------------------------------------------------------------
--  4. FAVOURITES
-- ---------------------------------------------------------------------
create table if not exists public.favorites (
  user_id     uuid not null references auth.users (id) on delete cascade,
  product_id  uuid not null references public.products (id) on delete cascade,
  created_at  timestamptz not null default now(),
  primary key (user_id, product_id)
);

-- ---------------------------------------------------------------------
--  5. STORE SETTINGS  (single row the admin edits)
-- ---------------------------------------------------------------------
create table if not exists public.store_settings (
  id                       integer primary key default 1 check (id = 1),
  store_name               text not null default 'Herbify',
  announcement             text not null default '' check (char_length(announcement) <= 200),
  contact_phone            text not null default '',
  delivery_fee             integer not null default 200 check (delivery_fee >= 0),
  free_delivery_threshold  integer check (free_delivery_threshold is null or free_delivery_threshold >= 0),
  accepting_orders         boolean not null default true,
  updated_at               timestamptz not null default now()
);
insert into public.store_settings (id) values (1) on conflict (id) do nothing;

drop trigger if exists settings_touch on public.store_settings;
create trigger settings_touch before update on public.store_settings
  for each row execute function public.touch_updated_at();

-- ---------------------------------------------------------------------
--  6. ORDERS + ORDER ITEMS
-- ---------------------------------------------------------------------
create sequence if not exists public.order_number_seq start 1001;

create table if not exists public.orders (
  id               uuid primary key default gen_random_uuid(),
  order_number     text not null unique
                   default ('HF-' || nextval('public.order_number_seq')::text),
  user_id          uuid not null references auth.users (id) on delete cascade,
  customer_name    text not null check (char_length(customer_name) between 2 and 100),
  phone            text not null check (phone ~ '^[0-9+()\- ]{7,20}$'),
  address          text not null check (char_length(address) between 8 and 300),
  city             text not null default '' check (char_length(city) <= 60),
  notes            text not null default '' check (char_length(notes) <= 500),
  payment_method   text not null default 'cod' check (payment_method in ('cod')),
  status           text not null default 'pending'
                   check (status in ('pending','confirmed','preparing','shipped','delivered','cancelled')),
  subtotal         integer not null check (subtotal >= 0),
  delivery_fee     integer not null default 0 check (delivery_fee >= 0),
  total            integer not null check (total >= 0),
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now()
);

create index if not exists orders_user_idx   on public.orders (user_id, created_at desc);
create index if not exists orders_status_idx on public.orders (status, created_at desc);

drop trigger if exists orders_touch on public.orders;
create trigger orders_touch before update on public.orders
  for each row execute function public.touch_updated_at();

create table if not exists public.order_items (
  id            bigint generated always as identity primary key,
  order_id      uuid not null references public.orders (id) on delete cascade,
  product_id    uuid references public.products (id) on delete set null,
  product_name  text not null,
  pack_size     text not null default '',
  unit_price    integer not null check (unit_price >= 0),
  quantity      integer not null check (quantity between 1 and 99),
  line_total    integer not null check (line_total >= 0)
);

create index if not exists order_items_order_idx on public.order_items (order_id);

-- ---------------------------------------------------------------------
--  7. CHECKOUT — prices are recalculated on the server, never trusted
--     from the app. Stock is reserved inside the same transaction.
--     p_items format: [{"product_id": "<uuid>", "quantity": 2}, ...]
-- ---------------------------------------------------------------------
create or replace function public.place_order(
  p_items          jsonb,
  p_customer_name  text,
  p_phone          text,
  p_address        text,
  p_city           text default '',
  p_notes          text default '',
  p_payment_method text default 'cod'
)
returns public.orders
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user      uuid := auth.uid();
  v_settings  public.store_settings;
  v_order     public.orders;
  v_item      jsonb;
  v_product   public.products;
  v_qty       integer;
  v_subtotal  integer := 0;
  v_fee       integer;
  v_seen      uuid[] := '{}';
begin
  if v_user is null then
    raise exception 'Please sign in to place an order';
  end if;

  select * into v_settings from public.store_settings where id = 1;
  if not v_settings.accepting_orders then
    raise exception 'The store is not accepting orders right now';
  end if;

  if p_items is null or jsonb_typeof(p_items) <> 'array'
     or jsonb_array_length(p_items) = 0 then
    raise exception 'Your bag is empty';
  end if;
  if jsonb_array_length(p_items) > 50 then
    raise exception 'Too many different products in one order';
  end if;

  -- Create the order first (totals are filled in below).
  insert into public.orders (user_id, customer_name, phone, address, city, notes,
                             payment_method, subtotal, delivery_fee, total)
  values (v_user, trim(p_customer_name), trim(p_phone), trim(p_address),
          coalesce(trim(p_city), ''), coalesce(trim(p_notes), ''),
          coalesce(p_payment_method, 'cod'), 0, 0, 0)
  returning * into v_order;

  for v_item in select * from jsonb_array_elements(p_items) loop
    v_qty := (v_item ->> 'quantity')::integer;
    if v_qty is null or v_qty < 1 or v_qty > 99 then
      raise exception 'Invalid quantity';
    end if;

    -- Lock the product row so two buyers can't take the last unit.
    select * into v_product
    from public.products
    where id = (v_item ->> 'product_id')::uuid
    for update;

    if not found or not v_product.is_active then
      raise exception 'A product in your bag is no longer available';
    end if;
    if v_product.id = any (v_seen) then
      raise exception 'Duplicate product in order';
    end if;
    v_seen := v_seen || v_product.id;

    if v_product.price is null then
      raise exception '% does not have a price yet', v_product.name;
    end if;
    if v_product.stock is not null then
      if v_product.stock < v_qty then
        raise exception 'Only % left in stock for %', v_product.stock, v_product.name;
      end if;
      update public.products set stock = stock - v_qty where id = v_product.id;
    end if;

    insert into public.order_items (order_id, product_id, product_name, pack_size,
                                    unit_price, quantity, line_total)
    values (v_order.id, v_product.id, v_product.name, v_product.pack_size,
            v_product.price, v_qty, v_product.price * v_qty);

    v_subtotal := v_subtotal + v_product.price * v_qty;
  end loop;

  v_fee := case
    when v_settings.free_delivery_threshold is not null
         and v_subtotal >= v_settings.free_delivery_threshold then 0
    else v_settings.delivery_fee
  end;

  update public.orders
     set subtotal = v_subtotal, delivery_fee = v_fee, total = v_subtotal + v_fee
   where id = v_order.id
  returning * into v_order;

  -- Remember the customer's details for next time.
  update public.profiles
     set full_name = coalesce(nullif(full_name, ''), trim(p_customer_name)),
         phone     = coalesce(nullif(phone, ''),     trim(p_phone)),
         address   = coalesce(nullif(address, ''),   trim(p_address)),
         city      = coalesce(nullif(city, ''),      nullif(trim(p_city), ''))
   where id = v_user;

  return v_order;
end;
$$;

-- ---------------------------------------------------------------------
--  8. ORDER STATUS CHANGES
--     Admin: moves an order through the workflow.
--     Customer: may cancel their own order while it is still pending.
--     Cancelling puts stock back.
-- ---------------------------------------------------------------------
create or replace function public.order_status_allowed(p_from text, p_to text)
returns boolean language sql immutable as $$
  select case p_from
    when 'pending'   then p_to in ('confirmed', 'cancelled')
    when 'confirmed' then p_to in ('preparing', 'cancelled')
    when 'preparing' then p_to in ('shipped', 'cancelled')
    when 'shipped'   then p_to in ('delivered')
    else false
  end;
$$;

create or replace function public.restock_order(p_order_id uuid)
returns void language sql security definer set search_path = public as $$
  update public.products p
     set stock = p.stock + oi.quantity
    from public.order_items oi
   where oi.order_id = p_order_id
     and oi.product_id = p.id
     and p.stock is not null;
$$;

create or replace function public.update_order_status(p_order_id uuid, p_status text)
returns public.orders
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order public.orders;
begin
  if not public.is_admin() then
    raise exception 'Admins only';
  end if;

  select * into v_order from public.orders where id = p_order_id for update;
  if not found then
    raise exception 'Order not found';
  end if;
  if not public.order_status_allowed(v_order.status, p_status) then
    raise exception 'Cannot move an order from % to %', v_order.status, p_status;
  end if;

  if p_status = 'cancelled' then
    perform public.restock_order(p_order_id);
  end if;

  update public.orders set status = p_status where id = p_order_id
  returning * into v_order;
  return v_order;
end;
$$;

create or replace function public.cancel_my_order(p_order_id uuid)
returns public.orders
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order public.orders;
begin
  select * into v_order from public.orders
   where id = p_order_id and user_id = auth.uid()
   for update;
  if not found then
    raise exception 'Order not found';
  end if;
  if v_order.status <> 'pending' then
    raise exception 'This order is already being processed and can no longer be cancelled';
  end if;

  perform public.restock_order(p_order_id);
  update public.orders set status = 'cancelled' where id = p_order_id
  returning * into v_order;
  return v_order;
end;
$$;

-- Function permissions: only signed-in users may call the RPCs.
revoke all on function public.place_order(jsonb, text, text, text, text, text, text) from public, anon;
revoke all on function public.update_order_status(uuid, text) from public, anon;
revoke all on function public.cancel_my_order(uuid) from public, anon;
revoke all on function public.restock_order(uuid) from public, anon, authenticated;
grant execute on function public.place_order(jsonb, text, text, text, text, text, text) to authenticated;
grant execute on function public.update_order_status(uuid, text) to authenticated;
grant execute on function public.cancel_my_order(uuid) to authenticated;

-- ---------------------------------------------------------------------
--  9. ROW LEVEL SECURITY — this is what actually protects the data
-- ---------------------------------------------------------------------
alter table public.profiles       enable row level security;
alter table public.categories     enable row level security;
alter table public.products       enable row level security;
alter table public.favorites      enable row level security;
alter table public.store_settings enable row level security;
alter table public.orders         enable row level security;
alter table public.order_items    enable row level security;

-- profiles
drop policy if exists "profiles: read own or admin"   on public.profiles;
drop policy if exists "profiles: update own or admin" on public.profiles;
create policy "profiles: read own or admin" on public.profiles
  for select to authenticated using (id = auth.uid() or public.is_admin());
create policy "profiles: update own or admin" on public.profiles
  for update to authenticated
  using (id = auth.uid() or public.is_admin())
  with check (id = auth.uid() or public.is_admin());

-- categories
drop policy if exists "categories: public read" on public.categories;
drop policy if exists "categories: admin write" on public.categories;
create policy "categories: public read" on public.categories
  for select to anon, authenticated using (is_active or public.is_admin());
create policy "categories: admin write" on public.categories
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- products
drop policy if exists "products: public read" on public.products;
drop policy if exists "products: admin write" on public.products;
create policy "products: public read" on public.products
  for select to anon, authenticated using (is_active or public.is_admin());
create policy "products: admin write" on public.products
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- favorites
drop policy if exists "favorites: own" on public.favorites;
create policy "favorites: own" on public.favorites
  for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- store settings
drop policy if exists "settings: public read" on public.store_settings;
drop policy if exists "settings: admin update" on public.store_settings;
create policy "settings: public read" on public.store_settings
  for select to anon, authenticated using (true);
create policy "settings: admin update" on public.store_settings
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- orders: read only. Inserts/updates go through the functions above.
drop policy if exists "orders: read own or admin" on public.orders;
create policy "orders: read own or admin" on public.orders
  for select to authenticated using (user_id = auth.uid() or public.is_admin());

drop policy if exists "order_items: read via order" on public.order_items;
create policy "order_items: read via order" on public.order_items
  for select to authenticated using (
    exists (
      select 1 from public.orders o
      where o.id = order_items.order_id
        and (o.user_id = auth.uid() or public.is_admin())
    )
  );

-- Table privileges (RLS still applies on top of these)
grant select on public.categories, public.products, public.store_settings to anon, authenticated;
grant insert, update, delete on public.categories, public.products to authenticated;
grant update on public.store_settings to authenticated;
grant select, update on public.profiles to authenticated;
grant select, insert, delete on public.favorites to authenticated;
grant select on public.orders, public.order_items to authenticated;
revoke insert, update, delete on public.orders, public.order_items from anon, authenticated;

-- ---------------------------------------------------------------------
-- 10. PRODUCT IMAGE STORAGE  (public bucket, only admins can upload)
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public)
values ('product-images', 'product-images', true)
on conflict (id) do update set public = true;

drop policy if exists "product images: public read"  on storage.objects;
drop policy if exists "product images: admin insert" on storage.objects;
drop policy if exists "product images: admin update" on storage.objects;
drop policy if exists "product images: admin delete" on storage.objects;
create policy "product images: public read" on storage.objects
  for select to anon, authenticated using (bucket_id = 'product-images');
create policy "product images: admin insert" on storage.objects
  for insert to authenticated with check (bucket_id = 'product-images' and public.is_admin());
create policy "product images: admin update" on storage.objects
  for update to authenticated using (bucket_id = 'product-images' and public.is_admin());
create policy "product images: admin delete" on storage.objects
  for delete to authenticated using (bucket_id = 'product-images' and public.is_admin());

-- Import the older case-sensitive catalog without renaming or deleting it.
-- Original tables remain available as a backup; imported IDs are stable so
-- rerunning this schema never duplicates catalog rows.
do $legacy_catalog$
declare
  legacy_categories_exist boolean;
  legacy_products_exist boolean;
  legacy_category_columns integer;
  legacy_product_columns integer;
begin
  legacy_categories_exist := to_regclass('public."Categories"') is not null;
  legacy_products_exist := to_regclass('public."Products"') is not null;

  if not legacy_categories_exist and not legacy_products_exist then
    return;
  end if;

  select count(*) into legacy_category_columns
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'Categories'
    and column_name in ('id', 'Name');

  select count(*) into legacy_product_columns
  from information_schema.columns
  where table_schema = 'public'
    and table_name = 'Products'
    and column_name in (
      'id', 'category_id', 'Name', 'description', 'price',
      'discount_price', 'stock', 'image_url', 'ingredients',
      'benefits', 'usage', 'precautions'
    );

  if not legacy_categories_exist or not legacy_products_exist
     or legacy_category_columns <> 2 or legacy_product_columns <> 12 then
    raise exception
      'Found legacy catalog tables, but their columns do not match the supported Categories/Products schema. The original tables were not changed.';
  end if;

  execute $import_categories$
    insert into public.categories (id, name, sort_order)
    select
      'legacy-' || replace(c.id::text, '-', ''),
      case
        when char_length(trim(coalesce(c."Name", ''))) between 2 and 60
          then trim(c."Name")
        when char_length(trim(coalesce(c."Name", ''))) > 60
          then left(trim(c."Name"), 60)
        else 'Category ' || left(c.id::text, 8)
      end,
      0
    from public."Categories" c
    on conflict (id) do nothing
  $import_categories$;

  execute $import_products$
    insert into public.products (
      id, slug, name, description, category_id, price, compare_at_price,
      stock, image_url, is_active, is_featured, sort_order
    )
    select
      p.id,
      'legacy-' ||
        left(
          trim(both '-' from regexp_replace(
            lower(coalesce(nullif(trim(p."Name"), ''), 'product')),
            '[^a-z0-9]+', '-', 'g'
          )),
          40
        ) ||
        '-' || replace(p.id::text, '-', ''),
      case
        when char_length(trim(coalesce(p."Name", ''))) between 2 and 120
          then trim(p."Name")
        when char_length(trim(coalesce(p."Name", ''))) > 120
          then left(trim(p."Name"), 120)
        else 'Product ' || left(p.id::text, 8)
      end,
      left(concat_ws(E'\n\n',
        nullif(trim(p.description), ''),
        case when nullif(trim(p.ingredients), '') is not null
          then 'Ingredients: ' || trim(p.ingredients) end,
        case when nullif(trim(p.benefits), '') is not null
          then 'Benefits: ' || trim(p.benefits) end,
        case when nullif(trim(p."usage"), '') is not null
          then 'Usage: ' || trim(p."usage") end,
        case when nullif(trim(p.precautions), '') is not null
          then 'Precautions: ' || trim(p.precautions) end
      ), 2000),
      'legacy-' || replace(c.id::text, '-', ''),
      case
        when p.discount_price is not null and p.discount_price >= 0
          and (p.price is null or p.discount_price < p.price)
          then round(p.discount_price)::integer
        else round(p.price)::integer
      end,
      case
        when p.price is not null and p.discount_price is not null
          and p.discount_price >= 0 and p.discount_price < p.price
          then round(p.price)::integer
        else null
      end,
      p.stock,
      left(p.image_url, 1000),
      true,
      false,
      0
    from public."Products" p
    join public."Categories" c on c.id = p.category_id
    on conflict (id) do nothing
  $import_products$;
end;
$legacy_catalog$;

notify pgrst, 'reload schema';
