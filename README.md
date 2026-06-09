# Smart Restaurant Management System

An all-in-one **Flutter + Firebase** platform that helps restaurants in Ghana,
Africa and beyond manage orders, tables, customers, inventory, reservations,
staff, payments, deliveries and business performance.

This repository is being built in **phases**. This first phase delivers a
compiling, runnable foundation with a complete domain model, clean architecture,
role-based navigation for all eight user roles, and a fully working **customer
ordering vertical slice** (browse → cart → checkout → live order tracking) plus
**kitchen** and **waiter** dashboards. It runs out of the box with in-memory data
and **no Firebase configuration required**.

> See [`docs/ROADMAP.md`](docs/ROADMAP.md) for what is implemented now and what
> is planned for later phases.

---

## Highlights

- **Clean Architecture** — `domain` (entities + repository interfaces),
  `data` (in-memory + Firebase implementations), `presentation` (feature
  screens), wired with the **repository pattern**.
- **Riverpod** state management and **GoRouter** role-based routing.
- **Material 3** design system with **light & dark mode** and responsive,
  tablet/desktop-friendly grids.
- **Firebase-optional**: ships with in-memory repositories seeded with realistic
  Ghanaian menu data; flip a single flag to use Firestore/Firebase Auth.
- **i18n**: English, Twi and French fully translated; Ga and Ewe scaffolded.
- **Eight roles**, each routed to its own dashboard.
- **Unit tests** for cart math, the order lifecycle and authentication.

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart 3) |
| State | `flutter_riverpod` |
| Routing | `go_router` |
| Backend (optional) | `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `firebase_messaging` |
| i18n | `flutter_localizations` + custom lightweight lookup |

## Project structure

```
lib/
├── app.dart                  # Root MaterialApp.router
├── main.dart                 # Bootstrap (+ optional Firebase init)
├── core/
│   ├── config/               # AppConfig (USE_FIREBASE flag)
│   ├── constants/            # Tax rate, loyalty rate, app name
│   ├── l10n/                 # AppLocalizations + translation tables
│   ├── router/               # GoRouter + route constants
│   ├── theme/                # Material 3 light/dark themes
│   ├── utils/                # Formatters (GH₵ currency, dates)
│   └── widgets/              # Shared widgets (FoodImage, RatingStars, …)
├── domain/
│   ├── entities/             # User, MenuItem, Order, Table, Reservation,
│   │                         # Inventory, Supplier, Payment, Delivery,
│   │                         # Loyalty, Review, CartItem
│   └── repositories/         # Abstract repository interfaces
├── data/
│   ├── mock/                 # In-memory repositories + seed data
│   └── firebase/             # Firestore & Firebase Auth implementations
├── providers/                # Riverpod providers & controllers
└── features/
    ├── auth/                 # Login & sign-up
    ├── customer/             # Home, menu, item detail, cart, orders, tracking
    ├── kitchen/              # Kitchen Display System
    ├── waiter/               # Waiter dashboard (tables + active orders)
    └── shared/               # Role dashboard (cashier/delivery/manager/owner/admin)
```

## Getting started

Requires the Flutter SDK (Dart 3). From the project root:

```sh
flutter pub get
flutter run            # choose a device: Chrome, Windows, Android, iOS
```

The app starts on the login screen. You can either create an account or use the
**one-tap demo logins** on the login screen to explore each role. Every demo
account uses the password `password`:

| Role | Email |
| --- | --- |
| Customer | `customer@demo.com` |
| Waiter | `waiter@demo.com` |
| Kitchen Staff | `kitchen@demo.com` |
| Cashier | `cashier@demo.com` |
| Delivery Driver | `delivery@demo.com` |
| Restaurant Manager | `manager@demo.com` |
| Restaurant Owner | `owner@demo.com` |
| System Administrator | `admin@demo.com` |

### Try the customer flow

1. Sign in as **Customer**.
2. Browse the **Home**/**Menu** tabs and add meals to your cart.
3. Open the **Cart** tab and **Place order**.
4. Watch the **live order tracking** progress bar.
5. In another login (e.g. **Kitchen**), accept and advance the order — the
   customer's tracking screen updates in real time (within the session).

## Using Firebase (optional)

The app runs entirely on in-memory data by default. To use a real backend:

1. Install the FlutterFire CLI and configure your project:
   ```sh
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
2. Deploy the security rules in [`firestore.rules`](firestore.rules).
3. Run with Firebase enabled:
   ```sh
   flutter run --dart-define=USE_FIREBASE=true
   ```

The repository providers automatically switch to the Firestore/Firebase Auth
implementations; **no UI code changes are required**.

## Quality checks

```sh
flutter analyze     # static analysis (lints)
flutter test        # unit tests
```

## Documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — layers, data flow, patterns.
- [`docs/DATABASE.md`](docs/DATABASE.md) — Firestore collections, relationships, ER diagram.
- [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md) — building & releasing per platform.
- [`docs/ROADMAP.md`](docs/ROADMAP.md) — phased feature plan.

## License

Released under the MIT License. See [`LICENSE`](LICENSE).
