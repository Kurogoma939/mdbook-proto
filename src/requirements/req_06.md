# 6. 制約条件

## 6.1 予算

開発予算: XXXX 万円

## 6.2 技術スタック

| レイヤー | 技術 |
|---------|------|
| フロントエンド | Next.js 15 (App Router) + TypeScript |
| バックエンド | FastAPI (Python 3.13+) |
| データベース | PostgreSQL 17 |
| モノレポ | Turborepo + pnpm |

## 6.3 UI制約

- エンドユーザー: モバイルファースト Web アプリ
- 管理系: PC/タブレット Web アプリ

## 6.4 決済

- オンライン決済サービス連携（変更不可）

## 6.5 認証

- 管理系: Auth.js v5
- エンドユーザー: OAuth 2.0 + JWT
