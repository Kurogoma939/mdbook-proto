# 3. テーブル定義

## auth ドメイン

### users

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | ユーザーID |
| email | VARCHAR(255) | UNIQUE, NOT NULL | メールアドレス |
| hashed_password | VARCHAR(255) | NOT NULL | ハッシュ化パスワード |
| display_name | VARCHAR(100) | NOT NULL | 表示名 |
| is_active | BOOLEAN | DEFAULT true | 有効フラグ |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新日時 |

### user_roles

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | ID |
| user_id | UUID | FK(users) | ユーザーID |
| store_id | UUID | FK(stores), NULL可 | 店舗ID（店舗スコープの場合） |
| role | ENUM | NOT NULL | ロール種別 |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |

**インデックス**: `(user_id, store_id, role)` UNIQUE

---

## store ドメイン

### stores

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | 店舗ID |
| name | VARCHAR(100) | NOT NULL | 店舗名 |
| address | TEXT | | 住所 |
| phone | VARCHAR(20) | | 電話番号 |
| is_active | BOOLEAN | DEFAULT true | 有効フラグ |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新日時 |

### business_hours

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | ID |
| store_id | UUID | FK(stores) | 店舗ID |
| day_of_week | SMALLINT | 0-6 | 曜日 |
| open_time | TIME | NOT NULL | 開店時間 |
| close_time | TIME | NOT NULL | 閉店時間 |

---

## customer ドメイン

### customers

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | 顧客ID |
| user_id | UUID | FK(users) | ユーザーID |
| customer_no | VARCHAR(20) | UNIQUE | 顧客番号 |
| name | VARCHAR(100) | NOT NULL | 氏名 |
| email | VARCHAR(255) | | メール |
| phone | VARCHAR(20) | | 電話番号 |
| status | ENUM | NOT NULL | ステータス |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新日時 |

---

## booking ドメイン

### reservations

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | 予約ID |
| customer_id | UUID | FK(customers) | 顧客ID |
| store_id | UUID | FK(stores) | 店舗ID |
| staff_id | UUID | FK(staff_profiles) | スタッフID |
| menu_id | UUID | FK(service_menus) | メニューID |
| start_at | TIMESTAMPTZ | NOT NULL | 開始日時 |
| end_at | TIMESTAMPTZ | NOT NULL | 終了日時 |
| status | ENUM | NOT NULL | 予約ステータス |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |

**EXCLUDE制約**: スタッフの時間重複防止

---

## subscription ドメイン

### plans

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | プランID |
| name | VARCHAR(50) | NOT NULL | プラン名 |
| price | INTEGER | NOT NULL | 月額（円） |
| monthly_limit | INTEGER | | 月間利用上限 |
| is_active | BOOLEAN | DEFAULT true | 有効フラグ |

### subscriptions

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | サブスクID |
| customer_id | UUID | FK(customers) | 顧客ID |
| plan_id | UUID | FK(plans) | プランID |
| home_store_id | UUID | FK(stores) | ホーム店舗ID |
| status | ENUM | NOT NULL | ステータス |
| current_month_usage | INTEGER | DEFAULT 0 | 当月利用回数 |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |

---

## payment ドメイン

### payments

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | 決済ID |
| customer_id | UUID | FK(customers) | 顧客ID |
| reservation_id | UUID | FK(reservations), NULL可 | 予約ID |
| amount | INTEGER | NOT NULL | 金額 |
| payment_type | ENUM | NOT NULL | 種別（SUBSCRIPTION/TICKET/CASH） |
| status | ENUM | NOT NULL | ステータス |
| created_at | TIMESTAMPTZ | NOT NULL | 作成日時 |

---

## pl ドメイン

### monthly_pl

| カラム | 型 | 制約 | 説明 |
|--------|---|------|------|
| id | UUID | PK | ID |
| store_id | UUID | FK(stores) | 店舗ID |
| year | SMALLINT | NOT NULL | 年 |
| month | SMALLINT | NOT NULL | 月 |
| revenue | INTEGER | DEFAULT 0 | 売上 |
| expenses | INTEGER | DEFAULT 0 | 経費 |
| operating_profit | INTEGER | DEFAULT 0 | 営業利益 |
| target_achievement_rate | DECIMAL(5,2) | | 目標達成率 |

**インデックス**: `(store_id, year, month)` UNIQUE
