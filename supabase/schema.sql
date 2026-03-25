-- Foodie Go schema for guest checkout (no auth required for v1)

create table if not exists public.products (
  id bigint generated always as identity primary key,
  name text not null,
  price numeric(10,2) not null check (price >= 0),
  image_path text not null,
  category text not null default 'General',
  is_best_seller boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id bigint generated always as identity primary key,
  customer_name text not null,
  phone text not null,
  address text not null,
  subtotal numeric(10,2) not null check (subtotal >= 0),
  gst numeric(10,2) not null check (gst >= 0),
  grand_total numeric(10,2) not null check (grand_total >= 0),
  created_at timestamptz not null default now()
);

create table if not exists public.order_items (
  id bigint generated always as identity primary key,
  order_id bigint not null references public.orders(id) on delete cascade,
  product_id bigint,
  item_name text not null,
  price numeric(10,2) not null check (price >= 0),
  quantity integer not null check (quantity > 0),
  item_total numeric(10,2) not null check (item_total >= 0),
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

-- Guest access policies for v1
drop policy if exists "products_are_publicly_readable" on public.products;
create policy "products_are_publicly_readable"
  on public.products
  for select
  to anon
  using (true);

drop policy if exists "orders_are_insertable_by_anon" on public.orders;
create policy "orders_are_insertable_by_anon"
  on public.orders
  for insert
  to anon
  with check (true);

drop policy if exists "order_items_are_insertable_by_anon" on public.order_items;
create policy "order_items_are_insertable_by_anon"
  on public.order_items
  for insert
  to anon
  with check (true);

-- Optional read-back in client if needed for confirmations/history later
drop policy if exists "orders_readable_by_anon" on public.orders;
create policy "orders_readable_by_anon"
  on public.orders
  for select
  to anon
  using (true);

drop policy if exists "order_items_readable_by_anon" on public.order_items;
create policy "order_items_readable_by_anon"
  on public.order_items
  for select
  to anon
  using (true);

-- Refresh catalog seed each time this script is run
truncate table public.products restart identity;

insert into public.products (name, price, image_path, category, is_best_seller)
values
  ('Coca-Cola', 49, 'assets/images/1.jpg', 'Drinks', true),
  ('Fanta', 49, 'assets/images/2.jpg', 'Drinks', false),
  ('Black Tea', 29, 'assets/images/3.jpg', 'Drinks', false),
  ('Virgin Mojito', 69, 'assets/images/4.jpg', 'Drinks', true),
  ('Blue lagoon', 69, 'assets/images/5.jpg', 'Drinks', false),
  ('Lassi', 49, 'assets/images/6.jpg', 'Drinks', false),
  ('Mineral water', 19, 'assets/images/7.jpg', 'Drinks', false),
  ('Tandoori Tea', 39, 'assets/images/8.jpg', 'Drinks', false),
  ('Green Tea', 35, 'assets/images/9.jpg', 'Drinks', false),
  ('Chafee', 49, 'assets/images/10.jpg', 'Drinks', false),
  ('Cappuccino', 59, 'assets/images/11.jpg', 'Drinks', true),
  ('Americano', 59, 'assets/images/12.jpg', 'Drinks', false),
  ('Espresso', 69, 'assets/images/13.jpg', 'Drinks', false),
  ('Latte', 69, 'assets/images/14.jpg', 'Drinks', false),
  ('Mochachino', 59, 'assets/images/15.jpg', 'Drinks', false),
  ('Mochiato', 59, 'assets/images/16.jpg', 'Drinks', false),
  ('Caramel Coffee', 59, 'assets/images/17.jpg', 'Drinks', false),
  ('Sprite', 49, 'assets/images/18.jpg', 'Drinks', false),
  ('Lemon Tea', 29, 'assets/images/19.jpg', 'Drinks', false),
  ('Milk Tea', 39, 'assets/images/20.jpg', 'Drinks', false),
  ('Chicken Biriyani', 119, 'assets/images/21.jpg', 'Rice', true),
  ('Mutton Biriyani', 129, 'assets/images/22.jpg', 'Rice', false),
  ('Kashmiri Pulao', 89, 'assets/images/23.jpg', 'Rice', false),
  ('Basanti Pulao', 99, 'assets/images/24.jpg', 'Rice', false),
  ('Jeera Rice', 79, 'assets/images/25.jpg', 'Rice', false),
  ('Veg Fried Rice', 119, 'assets/images/26.jpg', 'Rice', false),
  ('Mixed Fried Rice', 139, 'assets/images/27.jpg', 'Rice', false),
  ('Lemon Rice', 109, 'assets/images/28.jpg', 'Rice', false),
  ('Schezwan Fried Rice', 129, 'assets/images/29.jpg', 'Rice', false),
  ('Dal Fry', 79, 'assets/images/30.jpg', 'Veg Main', false),
  ('Tadka Dal', 79, 'assets/images/31.jpg', 'Veg Main', false),
  ('Dal Makhani', 109, 'assets/images/32.jpg', 'Veg Main', false),
  ('Mixed Vegetales', 79, 'assets/images/33.jpg', 'Veg Main', false),
  ('Paneer Butter Masala', 129, 'assets/images/34.jpg', 'Veg Main', true),
  ('Shahi Paneer', 119, 'assets/images/35.jpg', 'Veg Main', false),
  ('Palak Paneer', 109, 'assets/images/36.jpg', 'Veg Main', false),
  ('Kadhai Paneer', 119, 'assets/images/37.jpg', 'Veg Main', false),
  ('Paneer Tikka', 149, 'assets/images/38.jpg', 'Veg Main', false),
  ('Egg Bhurji', 99, 'assets/images/39.jpg', 'Egg', false),
  ('Egg Curry', 119, 'assets/images/40.jpg', 'Egg', false),
  ('Egg Keema', 89, 'assets/images/41.jpg', 'Egg', false),
  ('Masala Omlette', 79, 'assets/images/42.jpg', 'Egg', false),
  ('Egg Garlic Fry', 119, 'assets/images/43.jpg', 'Egg', false),
  ('Chickel Lollipop', 69, 'assets/images/44.jpg', 'Non-Veg Main', false),
  ('Chicken Tikka', 69, 'assets/images/45.jpg', 'Non-Veg Main', true),
  ('Chicken Hariyali', 199, 'assets/images/46.jpg', 'Non-Veg Main', true),
  ('Chicken Curry', 139, 'assets/images/47.jpg', 'Non-Veg Main', false),
  ('Chicken Pakora', 69, 'assets/images/48.jpg', 'Non-Veg Main', false),
  ('Chicken Shawarma', 109, 'assets/images/49.jpg', 'Non-Veg Main', false),
  ('Tangdi Kebab', 109, 'assets/images/50.jpg', 'Non-Veg Main', false),
  ('Bengali Mutton Kosha', 249, 'assets/images/51.jpg', 'Non-Veg Main', false),
  ('Kashmiri Mutton', 189, 'assets/images/52.jpg', 'Non-Veg Main', false),
  ('Galouti Kebab', 119, 'assets/images/53.jpg', 'Non-Veg Main', false),
  ('Mutton Shahi Roll', 149, 'assets/images/54.jpg', 'Non-Veg Main', false),
  ('Lachha Paratha', 39, 'assets/images/55.jpg', 'Breads', false),
  ('Butter Nun', 69, 'assets/images/56.jpg', 'Breads', false),
  ('Plain Nun', 59, 'assets/images/57.jpg', 'Breads', false),
  ('Baby Corn', 59, 'assets/images/58.jpg', 'Breads', false),
  ('Molten Choco Brownie', 49, 'assets/images/59.jpg', 'Dessert', true),
  ('Black Choco Lava', 79, 'assets/images/60.jpg', 'Dessert', false)
on conflict do nothing;
