# Roadmap

This product is being built in phases. Each phase keeps the app compiling,
tested and runnable.

## Phase 1 — Foundation (this PR) ✅

- Clean Architecture skeleton (domain / data / presentation) + repository pattern
- Riverpod state management, GoRouter role-based routing
- Material 3 theme with light & dark mode, responsive grids
- Domain models for **all** major entities (user, menu, order, table,
  reservation, inventory, supplier, payment, delivery, loyalty, review)
- In-memory repositories seeded with realistic Ghanaian data (Firebase-optional)
- Firestore + Firebase Auth repository implementations (behind `USE_FIREBASE`)
- Authentication (sign up / sign in) + one-tap demo logins for all 8 roles
- **Customer vertical slice**: home, menu browse + search + category filter,
  item detail, cart with tax/discount/total math, place order, live tracking
- **Kitchen Display System**: advance orders through the prep lifecycle
- **Waiter dashboard**: tables overview + active orders, mark served
- **Manager/Owner**: live revenue & order metrics; role dashboards for the rest
- i18n: English, Twi, French (full) + Ga, Ewe (scaffolded)
- Firestore collection design, ER diagram and security rules
- Unit tests (cart math, order lifecycle, auth) + CI (analyze + test)

## Phase 2 — Transactions & operations

- QR-code table ordering (generation + scanner)
- Reservation booking UI + manager approval workflow
- Payments: Cash, Mobile Money and Stripe; receipts & payment history
- Inventory stock-in/out with **automatic deduction** from sold meals (recipes)
- Supplier purchase orders & delivery tracking

## Phase 3 — Engagement & logistics

- Loyalty points earning/redemption + reward history
- Reviews & ratings (star, text, photo)
- Delivery driver app: accept job, Google Maps navigation, live ETA tracking
- Firebase Cloud Messaging push notifications

## Phase 4 — Intelligence & reach

- Analytics dashboards (daily/weekly/monthly/yearly, best/worst sellers)
- AI: sales forecasting, demand prediction, smart inventory suggestions
- Offline-first local persistence with background sync
- Full localization for all five languages + accessibility (large text,
  screen readers, voice navigation)
- Admin panel: restaurants, users, subscriptions, audit logs
