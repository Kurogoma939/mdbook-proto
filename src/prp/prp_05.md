# 5. エラーパターンと対処法

## 予約の競合

**問題**: 同じスタッフ・同じ時間帯に複数の予約が入る

**対策**: PostgreSQL の `EXCLUDE` 制約でDB レベルで排他制御

```sql
ALTER TABLE reservations
ADD CONSTRAINT no_double_booking
EXCLUDE USING gist (
    staff_id WITH =,
    tstzrange(start_at, end_at) WITH &&
) WHERE (status != 'CANCELLED');
```

## 決済Webhook の重複

**問題**: 決済サービスからのWebhookが重複送信される

**対策**: イベントIDによる冪等性チェック

```python
async def handle_webhook(event_id: str, payload: dict):
    if await redis.exists(f"webhook:{event_id}"):
        return  # 処理済み
    await redis.set(f"webhook:{event_id}", "1", ex=86400)
    await process_event(payload)
```

## 課金失敗

**問題**: 月額課金でカード決済が失敗する

**対策**:
1. 自動リトライ（3日後、7日後）
2. ステータスを `PAST_DUE` に変更
3. ユーザー・管理者に通知

## マルチテナント漏洩

**問題**: RLS を bypass してしまい他店舗のデータが見える

**対策**:
- 結合テストで必ず cross-tenant アクセスを検証
- RLS ポリシーの設定漏れをCIでチェック
