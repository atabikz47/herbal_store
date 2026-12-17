# Herbify — Herbal Store

A Flutter customer app and Supabase database setup.

```
herbal_store/
├── lib/                 Flutter customer app (shop, bag, checkout, orders, account)
├── test/                Unit + widget tests (run without internet)
├── supabase/
│   ├── 01_schema.sql    Tables, security rules, checkout function, image storage
│   ├── 02_seed.sql      Optional starter products + categories for a new store
│   ├── 03_ai_rate_limit.sql  Persistent rate limit for the AI assistant
│   └── functions/herbal-assistant/  Groq-backed product assistant
```

The admin website is a separate project and is not included in this repository.

---

## 1 · Set up the database (one time, ~3 minutes)

1. Open your project at **supabase.com → SQL Editor → New query**.
2. Paste **all** of `supabase/01_schema.sql` → **Run**. It creates the schema
   used by this app. If it finds the older case-sensitive `"Categories"` and
   `"Products"` tables, it copies their data into the new tables and leaves the
   originals untouched.
3. For a **new, empty store only**, run `supabase/02_seed.sql` to add the sample
   catalog. If you already have products, skip this so sample products are not
   added to your store.
4. **Make yourself the admin.** First create your account (sign up in the app, or
   Supabase → Authentication → Users → *Add user*). Then run:

   ```sql
   update public.profiles set role = 'admin' where email = 'YOUR-EMAIL@example.com';
   ```

   Admin roles can be managed from the Supabase dashboard.

5. *(Optional)* **Authentication → Providers → Email**: turn **Confirm email** off
   while testing, so new customers can sign in straight away.

> Existing mixed-case `"Categories"` and `"Products"` tables are preserved and
> imported automatically. If the schema script reports a different older
> lowercase `products`, `orders`, or `profiles` table, stop and share that error
> rather than deleting tables that may contain data.

## 2 · Run the customer app

1. Supabase → **Project Settings → API**. Copy the **Project URL** and the
   **anon public** key.
2. Paste them into `lib/config.dart`. The Project URL should look like
   `https://<project-ref>.supabase.co`; do not use the dashboard URL
   (`https://supabase.com/dashboard/project/...`).
3. Run:
   ```sh
   flutter pub get
   flutter run
   ```

(Alternative, without editing the file:
`flutter run --dart-define=SUPABASE_URL=https://xxx.supabase.co --dart-define=SUPABASE_ANON_KEY=eyJ...`)

## 3 · AI product assistant and WhatsApp contact

The home screen includes an AI product assistant and a WhatsApp contact button
for **03345024820**. The assistant uses Groq's `openai/gpt-oss-20b` model
through a Supabase Edge Function. The API key is stored on the server, never
in the Flutter app. The assistant is grounded in current active catalogue rows
rather than fine-tuned:
it only displays products that have a price, are not out of stock, and have a
written description. Product descriptions should contain accurate, reviewed
benefits and usage information. If the store has not documented those details,
the assistant will not use that product for a recommendation. In the store
admin, record label-verified details in each product description, for example:
`Benefits: ... Usage: ... Precautions: ...`. Do not add claims that are not
supported by the product label or a qualified professional.

To enable it:

1. Create a Groq API key in the Groq Console. Review Groq's current API
   pricing, quota, and data-use terms before using the service. Tell customers
   not to include names, contact details, or sensitive health information.
2. Install Node.js LTS if needed, then open PowerShell and run
   `supabase/deploy-herbal-assistant.ps1`. The first time, answer `N` when
   asked whether the assistant has already been set up. Use `Y` on later
   deployments to skip the rate-limit SQL. Follow the clipboard prompts for
   a [Supabase access token](https://supabase.com/dashboard/account/tokens).
   To save or replace the key pool, answer `Y` at the key prompt and copy one
   or more valid Groq keys separated by commas or new lines. Answer `N` to
   retain the existing keys. Clear the clipboard after setup.
3. Supabase supplies the project URL and server keys to Edge Functions. Keep
   `GROQ_API_KEYS`, the older `GROQ_API_KEY`, and `SUPABASE_SERVICE_ROLE_KEY`
   out of Flutter, build defines and version control.
4. Keep each product's description current in the store admin. The assistant
   does not train on customer conversations or create product facts.

The function uses a per-IP limit of 20 requests per hour. Serious symptom
phrases trigger a fixed professional-care response without a product
recommendation. This is a product finder, not a medical service. For medical
advice, customers can use the WhatsApp contact button.

Groq selects references to excerpts from currently available products. The
function resolves these against the same catalogue and returns exact quotes.
It retries a rejected or unreadable structured response once in JSON object
mode. Exact price lookups use the catalogue directly.

The function uses `GROQ_API_KEYS` when configured, with `GROQ_API_KEY` as the
single-key alternative. If Groq rejects a key, check the one-based `keySlot`
in the function logs. A worker skips invalid keys until it restarts. Replace
the key pool to remove a revoked key permanently. Keys on the same account
share its quota.

Run `node --test supabase/tests/herbal-assistant.test.mjs` with Node 22.18+
for offline function tests and `flutter test` for the customer app.

## 4 · Admin website

The admin website source is not part of this repository, so there is no admin
panel to run or deploy from this project. The database schema supports admin
roles and protects store data with Row Level Security.

---

## How security works

- The customer app uses the **anon public** key. Never put the
  `service_role` key in a client app or website.
- **Row Level Security** in the database decides who can do what:
  customers read the catalogue and only *their own* orders, favourites and profile;
  only profiles with `role = 'admin'` can change products, categories, settings,
  order status or roles. A customer can't make themselves admin — a trigger blocks it.
- **Checkout runs in the database** (`place_order`): prices are re-read from the
  products table, stock is checked and reserved in one transaction, and the delivery
  fee is calculated there. A modified app can't change what an order costs.
- Product images go to the public `product-images` bucket; only admins can upload.

## What changed from the previous version

**Removed bugs and risks**
- The *Customer / Admin* switch on the Profile page let **anyone** manage orders. It's gone;
  the customer app has no admin interface.
- Products were hard-coded in `product_catalog.dart`. They now load from Supabase
  (your 87 products were moved into `02_seed.sql`).
- Orders, favourites and the bag were lost when the app closed. Orders and favourites are
  now saved in Supabase; the bag is saved on the device.
- Adding a product past the 99 limit, or a product without a price from Favourites, crashed
  the app (uncaught errors). Now you get a friendly message.
- A product removed from the catalogue while in the bag crashed the bag. It's now flagged
  as unavailable and left out of checkout.
- Fixed the product grid overflowing on long names, the "Explore collection" button that did
  nothing, the cart badge showing "0", the non-existent `sans` font, and dialogs that didn't
  update when the bag changed.
- Prices are now calculated by the server, and stock can't go below zero.

**New**
- Professional redesign: Playfair Display + Inter typography, forest/clay palette,
  home page with banner, categories, featured and on-sale rails.
- Product detail page, full bag page with free-delivery progress, proper checkout
  form (saved address is pre-filled), order confirmation page, order tracking with a
  progress timeline, customer cancellation while an order is pending.
- Sign in / create account / forgot password.
- Account page: customer details, order stats, favourites, contact info — **no admin access**.
- Search (every word must match), sort by price/name, sub-category filters for medicines.
- Discounts (old price), stock levels, "sold out" and "only N left" badges.

## Tests

```sh
flutter test
```

`test/store_logic_test.dart` covers the bag, catalogue search/sort, delivery fees and
checkout rules; `test/widget_test.dart` runs the storefront with a fake backend.

---

## 4 · Web app + Google sign-in

**Web build (customer site + admin panel, one upload):** from `herbal_store_v2/` run
`.\build_web.ps1`, then upload the `dist/` folder to any static host
(Netlify, Cloudflare Pages, Firebase Hosting…). The store is at `/`, the admin
panel at `/admin/`. Both use the same Supabase project.

**Google sign-in setup (one time):**
1. Google Cloud Console → APIs & Services → Credentials → *Create OAuth client ID*
   → **Web application**. Add this Authorized redirect URI:
   `https://lwpgbezayqujjdprppii.supabase.co/auth/v1/callback`
2. Supabase → Authentication → Providers → **Google** → enable, paste the
   Client ID and Client Secret.
3. Supabase → Authentication → URL Configuration:
   - *Site URL*: your web address (e.g. `https://yourdomain.com`)
   - *Redirect URLs*: add `https://yourdomain.com`, `http://localhost:*`
     (for testing) and `herbify://login-callback` (Android app).

**Play Store:** change `applicationId` / `namespace` in
`android/app/build.gradle.kts` from `com.example.herbal_store` (Play rejects
`com.example`), create a signing key, then `flutter build appbundle --release`.
