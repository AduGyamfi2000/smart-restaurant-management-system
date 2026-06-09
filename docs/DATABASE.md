# Database design (Cloud Firestore)

The backend is modelled as a set of top-level Firestore collections. Document
shapes mirror the `toMap()`/`fromMap()` methods on the domain entities, so the
same models serialize to and from Firestore.

Collection names are centralised in
[`lib/data/firebase/firestore_refs.dart`](../lib/data/firebase/firestore_refs.dart).

## Collections

| Collection | Document id | Key fields |
| --- | --- | --- |
| `users` | auth uid | `name`, `email`, `phone`, `role`, `loyaltyPoints` |
| `menu_items` | item id | `name`, `description`, `price`, `category`, `imageUrls`, `available`, `rating` |
| `orders` | order id | `customerId`, `lines[]`, `status`, `subtotal`, `tax`, `total`, `createdAt` |
| `tables` | table id | `number`, `seats`, `qrCode`, `status` |
| `reservations` | reservation id | `customerId`, `tableId`, `dateTime`, `partySize`, `status` |
| `inventory` | item id | `name`, `unit`, `quantity`, `reorderLevel`, `supplierId`, `expiryDate` |
| `suppliers` | supplier id | `name`, `contact`, `email`, `products[]` |
| `payments` | payment id | `orderId`, `amount`, `method`, `status`, `createdAt` |
| `deliveries` | delivery id | `orderId`, `driverId`, `status`, `etaMinutes`, `latitude`, `longitude` |
| `loyalty_accounts` | customer id | `points`, `tier` |
| `loyalty_transactions` | tx id | `customerId`, `points`, `reason`, `createdAt` |
| `reviews` | review id | `menuItemId`, `customerId`, `rating`, `comment`, `photoUrls[]` |

`orders` embeds its line items as an array of maps (`lines[]`) rather than a
subcollection, because lines are always read and written together with the order.

## Entity–relationship diagram

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    USERS ||--o{ RESERVATIONS : makes
    USERS ||--|| LOYALTY_ACCOUNTS : has
    USERS ||--o{ LOYALTY_TRANSACTIONS : earns
    USERS ||--o{ REVIEWS : writes

    MENU_ITEMS ||--o{ ORDER_LINES : "appears in"
    MENU_ITEMS ||--o{ REVIEWS : receives

    ORDERS ||--|{ ORDER_LINES : contains
    ORDERS ||--o| PAYMENTS : "paid by"
    ORDERS ||--o| DELIVERIES : "fulfilled by"

    TABLES ||--o{ RESERVATIONS : "reserved as"
    TABLES ||--o{ ORDERS : "dined at"

    SUPPLIERS ||--o{ INVENTORY : supplies

    USERS {
        string id PK
        string name
        string email
        string phone
        string role
        int loyaltyPoints
    }
    MENU_ITEMS {
        string id PK
        string name
        double price
        string category
        bool available
        double rating
    }
    ORDERS {
        string id PK
        string customerId FK
        string tableId FK
        string status
        double total
        datetime createdAt
    }
    ORDER_LINES {
        string menuItemId FK
        string name
        double unitPrice
        int quantity
    }
    TABLES {
        string id PK
        int number
        int seats
        string qrCode
        string status
    }
    RESERVATIONS {
        string id PK
        string customerId FK
        string tableId FK
        datetime dateTime
        int partySize
        string status
    }
    INVENTORY {
        string id PK
        string name
        double quantity
        double reorderLevel
        string supplierId FK
    }
    SUPPLIERS {
        string id PK
        string name
        string contact
    }
    PAYMENTS {
        string id PK
        string orderId FK
        double amount
        string method
        string status
    }
    DELIVERIES {
        string id PK
        string orderId FK
        string driverId FK
        string status
        int etaMinutes
    }
    LOYALTY_ACCOUNTS {
        string customerId PK
        int points
        string tier
    }
    REVIEWS {
        string id PK
        string menuItemId FK
        string customerId FK
        int rating
    }
```

## Security rules

A starter rule set lives in [`firestore.rules`](../firestore.rules). It:

- requires authentication for all reads/writes,
- lets a user read/write only their own `users/{uid}` document,
- allows any signed-in user to read the menu/tables but restricts writes to
  staff (via a custom claim / role lookup),
- lets customers create their own orders and read their own order history.

These rules are a secure-by-default starting point and should be tightened with
custom claims as later phases add fine-grained staff permissions.
