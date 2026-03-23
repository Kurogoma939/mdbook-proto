# 2. ER図（Mermaid）

## 全体ER図

```mermaid
erDiagram
    users ||--o{ user_roles : "has"
    users ||--o| customers : "is"
    users ||--o| staff_profiles : "is"
    stores ||--o{ business_hours : "has"
    stores ||--o{ store_holidays : "has"
    stores ||--o{ staff_profiles : "belongs"
    stores ||--o{ reservations : "has"
    stores ||--o{ service_menus : "offers"
    customers ||--o{ reservations : "books"
    customers ||--o{ subscriptions : "subscribes"
    staff_profiles ||--o{ reservations : "serves"
    service_menus ||--o{ reservations : "for"
    subscriptions }o--|| plans : "based_on"
    reservations ||--o{ payments : "generates"
    subscriptions ||--o{ payments : "generates"
    stores ||--o{ monthly_pl : "has"
```

## 認証・ロール管理

```mermaid
erDiagram
    users {
        uuid id PK
        string email
        string hashed_password
        string display_name
        boolean is_active
        timestamp created_at
    }
    user_roles {
        uuid id PK
        uuid user_id FK
        uuid store_id FK
        enum role
        timestamp created_at
    }
    users ||--o{ user_roles : "has"
```

## 店舗・スタッフ

```mermaid
erDiagram
    stores {
        uuid id PK
        string name
        string address
        string phone
        boolean is_active
        timestamp created_at
    }
    business_hours {
        uuid id PK
        uuid store_id FK
        int day_of_week
        time open_time
        time close_time
    }
    staff_profiles {
        uuid id PK
        uuid user_id FK
        uuid store_id FK
        string display_name
        string bio
        boolean is_active
    }
    staff_schedules {
        uuid id PK
        uuid staff_id FK
        int day_of_week
        time start_time
        time end_time
    }
    stores ||--o{ business_hours : "has"
    stores ||--o{ staff_profiles : "has"
    staff_profiles ||--o{ staff_schedules : "has"
```

## 顧客・予約

```mermaid
erDiagram
    customers {
        uuid id PK
        uuid user_id FK
        string customer_no
        string name
        string email
        string phone
        enum status
        timestamp created_at
    }
    reservations {
        uuid id PK
        uuid customer_id FK
        uuid store_id FK
        uuid staff_id FK
        uuid menu_id FK
        timestamp start_at
        timestamp end_at
        enum status
        timestamp created_at
    }
    customers ||--o{ reservations : "books"
```

## サブスクリプション・決済

```mermaid
erDiagram
    plans {
        uuid id PK
        string name
        int price
        int monthly_limit
        boolean is_active
    }
    subscriptions {
        uuid id PK
        uuid customer_id FK
        uuid plan_id FK
        uuid home_store_id FK
        enum status
        int current_month_usage
        timestamp created_at
    }
    payments {
        uuid id PK
        uuid customer_id FK
        uuid reservation_id FK
        int amount
        enum payment_type
        enum status
        timestamp created_at
    }
    plans ||--o{ subscriptions : "has"
    subscriptions ||--o{ payments : "generates"
```

## PL・KPI

```mermaid
erDiagram
    monthly_pl {
        uuid id PK
        uuid store_id FK
        int year
        int month
        int revenue
        int expenses
        int operating_profit
        decimal target_achievement_rate
    }
    kpi_monthly {
        uuid id PK
        uuid store_id FK
        int year
        int month
        int new_customers
        int cancellations
        decimal utilization_rate
    }
    stores ||--o{ monthly_pl : "has"
    stores ||--o{ kpi_monthly : "has"
```
