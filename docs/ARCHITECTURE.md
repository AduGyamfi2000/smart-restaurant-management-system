# Architecture

The app follows **Clean Architecture** with three layers and a strict dependency
direction: `presentation → domain ← data`. The presentation and data layers both
depend on the domain layer; the domain layer depends on nothing.

```
┌────────────────────────────────────────────────────────────┐
│ presentation (features/*)                                    │
│  Screens & widgets (Riverpod ConsumerWidgets), GoRouter      │
└───────────────┬───────────────────────────┬─────────────────┘
                │ watches providers          │ calls
                ▼                            ▼
┌────────────────────────────────────────────────────────────┐
│ providers/                                                   │
│  Repository providers, controllers (session, cart, settings)│
│  Stream providers (menu, orders, tables, …)                 │
└───────────────┬───────────────────────────┬─────────────────┘
                │ depends on interfaces      │
                ▼                            ▼
┌──────────────────────────┐   ┌────────────────────────────┐
│ domain/                  │   │ data/                       │
│  entities (pure Dart)    │◄──│  mock/  (in-memory + seed)  │
│  repositories (abstract) │   │  firebase/ (Firestore/Auth) │
└──────────────────────────┘   └────────────────────────────┘
```

## Layers

### Domain (`lib/domain`)
Pure Dart, no Flutter or Firebase imports.
- **Entities** — immutable models with `copyWith`, `toMap`/`fromMap`
  (`MenuItem`, `RestaurantOrder`, `RestaurantTable`, `Reservation`,
  `InventoryItem`, `Supplier`, `Payment`, `Delivery`, `LoyaltyAccount`,
  `Review`, `AppUser`, `CartItem`).
- **Repository interfaces** — the contracts the presentation layer depends on
  (`AuthRepository`, `MenuRepository`, `OrderRepository`, …).

### Data (`lib/data`)
Two interchangeable implementations of every repository:
- **`mock/`** — in-memory repositories backed by `SeedData`. Used by default so
  the app runs with zero configuration. Streams are broadcast so the UI updates
  live within a session.
- **`firebase/`** — `FirestoreMenuRepository`, `FirestoreOrderRepository` and
  `FirebaseAuthRepository`, used when `AppConfig.useFirebase` is enabled.

### Presentation (`lib/features`)
Feature-first folders. Screens are Riverpod `ConsumerWidget`s that watch
providers and never touch repositories directly except through providers.

## State management

[Riverpod](https://riverpod.dev) is used throughout:

- `repository_providers.dart` exposes each repository, choosing the Firebase or
  in-memory implementation based on `AppConfig.useFirebase`.
- **Controllers** (`Notifier`s): `SessionController` (auth), `CartController`
  (cart + totals), `SettingsController` (theme + locale).
- **Stream providers** (`data_providers.dart`) expose live lists (menu, orders,
  tables, reservations, inventory) and per-id streams for order tracking.

Because screens depend only on providers and abstract interfaces, swapping the
backend from in-memory to Firebase touches **no UI code**.

## Routing

`go_router` drives navigation. The router (`core/router/app_router.dart`):
- redirects unauthenticated users to `/login`,
- redirects authenticated users away from auth routes to the **home for their
  role** (`AppRoutes.homeForRole`),
- refreshes whenever the session changes via a `refreshListenable`.

## Theming & i18n

- `AppTheme` builds Material 3 light/dark `ThemeData` from a seed color.
- `AppLocalizations` resolves keys against `AppStrings`, falling back to English.
  The Flutter framework's `Default*Localizations` delegates are registered so
  languages without full framework translations (Twi/Ga/Ewe) never crash.
