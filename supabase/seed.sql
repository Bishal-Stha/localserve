-- LocalServe demo seed data (rebrandable bakery demo for Itahari)
-- Safe to re-run: uses ON CONFLICT clauses on deterministic UUIDs / unique slugs.

-- 1. Business Settings
insert into public.business_settings (
  id,
  business_name,
  tagline,
  description,
  primary_phone,
  whatsapp_number,
  email,
  currency_code,
  default_delivery_fee_npr
)
values (
  '00000000-0000-4000-8000-000000000001',
  'LocalServe Bakery',
  'Freshly baked daily in Itahari — order online, confirm on WhatsApp.',
  'Handcrafted cakes, pastries, artisan breads, and savoury snacks made fresh every morning across our Itahari branches. Browse the menu, place your pickup or delivery request, and confirm instantly on WhatsApp.',
  '+977-9800000000',
  '9779800000000',
  'hello@localserve.example',
  'NPR',
  80
)
on conflict (id) do update set
  business_name = excluded.business_name,
  tagline = excluded.tagline,
  description = excluded.description,
  primary_phone = excluded.primary_phone,
  whatsapp_number = excluded.whatsapp_number,
  email = excluded.email,
  default_delivery_fee_npr = excluded.default_delivery_fee_npr;

-- 2. Branches
insert into public.branches (
  id,
  name,
  address,
  phone,
  whatsapp_number,
  opening_time,
  closing_time,
  is_active
)
values
  (
    '00000000-0000-4000-8000-000000000101',
    'Itahari Main Chowk',
    'Main Chowk, Near Bhatbhateni Road, Itahari-6, Sunsari',
    '+977-9800000001',
    '9779800000001',
    '07:30:00',
    '20:30:00',
    true
  ),
  (
    '00000000-0000-4000-8000-000000000102',
    'Dharan Road Outlet',
    'Dharan Road, Opposite Bus Park Gate, Itahari-9, Sunsari',
    '+977-9800000002',
    '9779800000002',
    '08:00:00',
    '20:00:00',
    true
  )
on conflict (id) do update set
  name = excluded.name,
  address = excluded.address,
  phone = excluded.phone,
  whatsapp_number = excluded.whatsapp_number,
  opening_time = excluded.opening_time,
  closing_time = excluded.closing_time,
  is_active = excluded.is_active;

-- 3. Categories
insert into public.categories (id, name, slug, description, sort_order, is_active)
values
  (
    '00000000-0000-4000-8000-000000000201',
    'Celebration Cakes',
    'celebration-cakes',
    'Custom and classic layered cakes for birthdays, anniversaries, and gatherings.',
    1,
    true
  ),
  (
    '00000000-0000-4000-8000-000000000202',
    'Pastries & Slices',
    'pastries-slices',
    'Single-serve treats, tarts, and creamy cake slices made fresh daily.',
    2,
    true
  ),
  (
    '00000000-0000-4000-8000-000000000203',
    'Breads & Buns',
    'breads-buns',
    'Soft milk loaves, sourdough, garlic buns, and morning rolls.',
    3,
    true
  ),
  (
    '00000000-0000-4000-8000-000000000204',
    'Savoury Snacks',
    'savoury-snacks',
    'Flaky patties, croissants, and freshly baked savoury bites.',
    4,
    true
  ),
  (
    '00000000-0000-4000-8000-000000000205',
    'Cookies & Gift Boxes',
    'cookies-gift-boxes',
    'Crisp butter cookies, brownies, and curated snack boxes.',
    5,
    true
  )
on conflict (slug) do update set
  name = excluded.name,
  description = excluded.description,
  sort_order = excluded.sort_order,
  is_active = excluded.is_active;

-- 4. Products (prices in whole NPR)
insert into public.products (
  id,
  category_id,
  name,
  slug,
  description,
  price_npr,
  compare_at_price_npr,
  image_url,
  is_available,
  is_featured,
  stock_quantity,
  preparation_minutes
)
values
  (
    '00000000-0000-4000-8000-000000000301',
    '00000000-0000-4000-8000-000000000201',
    'Classic Black Forest Cake (1 lb)',
    'classic-black-forest-cake-1lb',
    'Moist chocolate sponge layered with whipped cream, cherry compote, and dark chocolate shavings.',
    850,
    950,
    null,
    true,
    true,
    null,
    45
  ),
  (
    '00000000-0000-4000-8000-000000000302',
    '00000000-0000-4000-8000-000000000201',
    'Belgian Chocolate Truffle Cake (1 lb)',
    'belgian-chocolate-truffle-cake-1lb',
    'Rich dark chocolate ganache layered between velvety cocoa sponges for true chocolate lovers.',
    1200,
    null,
    null,
    true,
    true,
    null,
    60
  ),
  (
    '00000000-0000-4000-8000-000000000303',
    '00000000-0000-4000-8000-000000000201',
    'Fresh Mango Cream Cake (1 lb)',
    'fresh-mango-cream-cake-1lb',
    'Light vanilla sponge filled with seasonal mango puree and softly sweetened cream.',
    980,
    null,
    null,
    true,
    false,
    null,
    45
  ),
  (
    '00000000-0000-4000-8000-000000000304',
    '00000000-0000-4000-8000-000000000202',
    'Red Velvet Slice',
    'red-velvet-slice',
    'Classic buttermilk cocoa slice finished with tangy cream cheese frosting.',
    180,
    null,
    null,
    true,
    true,
    18,
    10
  ),
  (
    '00000000-0000-4000-8000-000000000305',
    '00000000-0000-4000-8000-000000000202',
    'Butterscotch Crunch Pastry',
    'butterscotch-crunch-pastry',
    'Golden sponge with caramel drizzle, praline crunch, and whipped cream.',
    140,
    null,
    null,
    true,
    false,
    24,
    10
  ),
  (
    '00000000-0000-4000-8000-000000000306',
    '00000000-0000-4000-8000-000000000202',
    'Dark Chocolate Fudge Brownie',
    'dark-chocolate-fudge-brownie',
    'Dense, crackle-topped brownie baked with roasted walnuts and dark cocoa.',
    160,
    null,
    null,
    true,
    true,
    15,
    10
  ),
  (
    '00000000-0000-4000-8000-000000000307',
    '00000000-0000-4000-8000-000000000203',
    'Japanese Milk Bread Loaf',
    'japanese-milk-bread-loaf',
    'Feather-soft, slightly sweet sandwich loaf baked fresh every morning.',
    150,
    null,
    null,
    true,
    false,
    12,
    15
  ),
  (
    '00000000-0000-4000-8000-000000000308',
    '00000000-0000-4000-8000-000000000203',
    'Whole Wheat Multigrain Loaf',
    'whole-wheat-multigrain-loaf',
    'Hearty loaf topped with toasted flax, sesame, and sunflower seeds.',
    190,
    null,
    null,
    true,
    false,
    10,
    15
  ),
  (
    '00000000-0000-4000-8000-000000000309',
    '00000000-0000-4000-8000-000000000203',
    'Garlic Herb Dinner Rolls (Pack of 6)',
    'garlic-herb-dinner-rolls-pack-6',
    'Warm pull-apart buns brushed with roasted garlic butter and parsley.',
    220,
    250,
    null,
    true,
    false,
    14,
    20
  ),
  (
    '00000000-0000-4000-8000-000000000310',
    '00000000-0000-4000-8000-000000000204',
    'Butter Croissant',
    'butter-croissant',
    'Crisp, flaky laminated pastry made with cultured butter.',
    130,
    null,
    null,
    true,
    true,
    20,
    15
  ),
  (
    '00000000-0000-4000-8000-000000000311',
    '00000000-0000-4000-8000-000000000204',
    'Spicy Chicken Puff Patty',
    'spicy-chicken-puff-patty',
    'Flaky golden puff filled with minced spiced chicken and herbs.',
    95,
    null,
    null,
    true,
    false,
    30,
    15
  ),
  (
    '00000000-0000-4000-8000-000000000312',
    '00000000-0000-4000-8000-000000000204',
    'Paneer Tikka Roll',
    'paneer-tikka-roll',
    'Soft baked bread roll stuffed with smoky paneer tikka and mint chutney.',
    120,
    null,
    null,
    false,
    false,
    0,
    15
  ),
  (
    '00000000-0000-4000-8000-000000000313',
    '00000000-0000-4000-8000-000000000205',
    'Almond Butter Cookies (250g)',
    'almond-butter-cookies-250g',
    'Melt-in-the-mouth shortbread cookies studded with toasted almond slivers.',
    320,
    null,
    null,
    true,
    false,
    20,
    10
  ),
  (
    '00000000-0000-4000-8000-000000000314',
    '00000000-0000-4000-8000-000000000205',
    'Assorted Brownie & Cookie Gift Box',
    'assorted-brownie-cookie-gift-box',
    'Gift-ready box with 4 fudge brownies, 6 almond cookies, and 2 chocolate tarts.',
    890,
    990,
    null,
    true,
    true,
    8,
    25
  )
on conflict (slug) do update set
  category_id = excluded.category_id,
  name = excluded.name,
  description = excluded.description,
  price_npr = excluded.price_npr,
  compare_at_price_npr = excluded.compare_at_price_npr,
  is_available = excluded.is_available,
  is_featured = excluded.is_featured,
  stock_quantity = excluded.stock_quantity,
  preparation_minutes = excluded.preparation_minutes;
