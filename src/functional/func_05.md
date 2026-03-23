# 5. 認証フロー

## 管理系認証フロー

```mermaid
sequenceDiagram
    actor User as ユーザー
    participant FE as フロントエンド
    participant Auth as 認証サーバー
    participant API as APIサーバー
    participant DB as データベース

    User->>FE: ログインページにアクセス
    FE->>Auth: 認証リクエスト（メール/パスワード）
    Auth->>DB: ユーザー検証
    DB-->>Auth: ユーザー情報
    Auth-->>FE: JWT (access_token + refresh_token)
    FE->>FE: トークンを保存

    User->>FE: 画面操作
    FE->>API: APIリクエスト (Authorization: Bearer {token})
    API->>API: JWT検証 + RBAC チェック
    API->>DB: データ取得 (RLS適用)
    DB-->>API: データ
    API-->>FE: レスポンス
    FE-->>User: 画面表示
```

## エンドユーザー認証フロー

```mermaid
sequenceDiagram
    actor User as エンドユーザー
    participant App as モバイルアプリ
    participant OAuth as OAuth Provider
    participant API as APIサーバー
    participant DB as データベース

    User->>App: アプリにアクセス
    App->>OAuth: OAuth認証リクエスト
    OAuth-->>App: 認証トークン + ユーザー情報
    App->>API: POST /auth/oauth-login (provider_token)
    API->>DB: ユーザー検索/作成
    DB-->>API: ユーザー情報
    API-->>App: JWT (access_token + refresh_token)
    App->>App: トークンを保存

    User->>App: 予約操作
    App->>API: APIリクエスト (Authorization: Bearer {token})
    API->>API: JWT検証
    API->>DB: データ取得
    DB-->>API: データ
    API-->>App: レスポンス
    App-->>User: 画面表示
```

## トークンリフレッシュ

```mermaid
sequenceDiagram
    participant FE as フロントエンド
    participant API as APIサーバー

    FE->>API: APIリクエスト (期限切れtoken)
    API-->>FE: 401 Unauthorized
    FE->>API: POST /auth/refresh (refresh_token)
    API-->>FE: 新しいJWT
    FE->>API: リトライ (新しいtoken)
    API-->>FE: 正常レスポンス
```
