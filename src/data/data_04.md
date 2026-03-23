# 4. マルチテナント設計

## 方針

PostgreSQL の **Row Level Security (RLS)** を使用してマルチテナント分離を実現する。

## RLS ポリシー

### 店舗スコープのテーブル

以下のテーブルは `store_id` でフィルタリングする:

- `reservations`
- `monthly_pl`
- `kpi_monthly`
- `business_hours`
- `store_holidays`

```sql
-- 例: reservations テーブルの RLS ポリシー
ALTER TABLE reservations ENABLE ROW LEVEL SECURITY;

CREATE POLICY reservations_store_isolation ON reservations
    USING (store_id IN (
        SELECT store_id FROM user_roles
        WHERE user_id = current_setting('app.current_user_id')::uuid
    ));
```

### 全店舗横断のテーブル

以下のテーブルは店舗をまたいで参照可能（本部管理者のみ全件アクセス）:

- `customers`（複数店舗で利用可能なため）
- `plans`（全店共通）

## テナント構造

```
テナント（本部）
├── 店舗A
│   ├── 予約データ（RLS: store_id = A）
│   ├── PL データ（RLS: store_id = A）
│   └── スタッフ（RLS: store_id = A）
├── 店舗B
│   ├── 予約データ（RLS: store_id = B）
│   ├── PL データ（RLS: store_id = B）
│   └── スタッフ（RLS: store_id = B）
└── 共有データ
    ├── 顧客マスタ（全店舗横断）
    └── プランマスタ（全店舗共通）
```
