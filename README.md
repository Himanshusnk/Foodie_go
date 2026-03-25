# Foodie Go Flutter (Web-First)

Flutter migration of the original Tkinter e-commerce concept.

## Features

- Home, Menu, Checkout, and About screens
- Dynamic product catalog from Supabase (`products` table)
- Central cart state with subtotal + 15% GST + grand total
- Guest checkout order creation in Supabase (`orders`, `order_items`)
- Responsive layout for web and mobile widths
- Fallback local demo mode if Supabase keys are not supplied

## Setup

1. Install dependencies:

```bash
flutter pub get
```

2. Create Supabase tables and policies by running SQL from:

- `supabase/schema.sql`

3. Run app with Supabase config:

```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=YOUR_URL \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

If you skip the `dart-define` values, the app runs in local fallback mode.

## Tests

```bash
flutter test
```
