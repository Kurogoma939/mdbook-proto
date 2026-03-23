# 4. API仕様（主要エンドポイント）

## 型定義

```typescript
// 共通
type UUID = string;
type ISO8601 = string;

// ユーザー・認証
type UserRole = 'SUPER_ADMIN' | 'STORE_ADMIN' | 'STAFF' | 'SERVICE_STAFF' | 'CUSTOMER';

// 顧客ステータス
type CustomerStatus = 'NEW' | 'TRIAL' | 'SUBSCRIBED' | 'PAUSED' | 'CANCELLED';

// 予約ステータス
type ReservationStatus = 'CONFIRMED' | 'CANCELLED' | 'COMPLETED' | 'NO_SHOW';

// サブスクリプションステータス
type SubscriptionStatus = 'ACTIVE' | 'PAUSED' | 'CANCELLED' | 'PAST_DUE';
```

## エンドポイント一覧

### 認証

| メソッド | パス | 概要 |
|---------|------|------|
| POST | `/api/v1/auth/login` | ログイン |
| POST | `/api/v1/auth/logout` | ログアウト |
| POST | `/api/v1/auth/refresh` | トークンリフレッシュ |
| GET | `/api/v1/auth/me` | 認証ユーザー情報取得 |

### 店舗

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/stores` | 店舗一覧 |
| POST | `/api/v1/stores` | 店舗作成 |
| GET | `/api/v1/stores/{id}` | 店舗詳細 |
| PUT | `/api/v1/stores/{id}` | 店舗更新 |
| DELETE | `/api/v1/stores/{id}` | 店舗削除 |

### メニュー

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/stores/{storeId}/menus` | メニュー一覧 |
| POST | `/api/v1/stores/{storeId}/menus` | メニュー作成 |
| PUT | `/api/v1/stores/{storeId}/menus/{id}` | メニュー更新 |
| DELETE | `/api/v1/stores/{storeId}/menus/{id}` | メニュー削除 |

### 予約

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/stores/{storeId}/reservations` | 予約一覧 |
| POST | `/api/v1/stores/{storeId}/reservations` | 予約作成 |
| GET | `/api/v1/stores/{storeId}/reservations/{id}` | 予約詳細 |
| PUT | `/api/v1/stores/{storeId}/reservations/{id}` | 予約更新 |
| POST | `/api/v1/stores/{storeId}/reservations/{id}/cancel` | 予約キャンセル |
| GET | `/api/v1/stores/{storeId}/slots` | 空き枠取得 |

### 顧客

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/customers` | 顧客一覧 |
| POST | `/api/v1/customers` | 顧客作成 |
| GET | `/api/v1/customers/{id}` | 顧客詳細 |
| PUT | `/api/v1/customers/{id}` | 顧客更新 |
| GET | `/api/v1/customers/{id}/reservations` | 顧客の予約履歴 |

### サブスクリプション

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/subscriptions` | サブスクリプション一覧 |
| POST | `/api/v1/subscriptions` | サブスクリプション作成 |
| PUT | `/api/v1/subscriptions/{id}` | サブスクリプション更新 |
| POST | `/api/v1/subscriptions/{id}/pause` | 休止 |
| POST | `/api/v1/subscriptions/{id}/resume` | 復帰 |
| POST | `/api/v1/subscriptions/{id}/cancel` | 解約 |

### 決済

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/payments` | 決済一覧 |
| POST | `/api/v1/payments/refund` | 返金処理 |
| POST | `/api/v1/webhooks/payment` | 決済Webhook受信 |

### ダッシュボード

| メソッド | パス | 概要 |
|---------|------|------|
| GET | `/api/v1/dashboard/hq` | 本部ダッシュボード |
| GET | `/api/v1/dashboard/store/{storeId}` | 店舗ダッシュボード |
| GET | `/api/v1/kpi/monthly` | 月次KPI |

## セキュリティ

- 全エンドポイントでJWT認証必須（`/auth/login` を除く）
- RBAC によるエンドポイント別アクセス制御
- `store_id` による RLS でのテナント分離
