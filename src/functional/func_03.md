# 3. 画面遷移図

## 本部管理者（Web）

```mermaid
flowchart TB
  HQ001["HQ-001<br/>ダッシュボード"]
  HQ002["HQ-002<br/>店舗一覧"]
  HQ002a["HQ-002a<br/>店舗詳細"]
  HQ003["HQ-003<br/>全店舗PL"]
  HQ003a["HQ-003a<br/>個別PL詳細"]
  HQ004["HQ-004<br/>ロイヤリティ・決済"]
  HQ005["HQ-005<br/>KPI管理"]
  HQ006["HQ-006<br/>プランマスタ"]
  HQ007["HQ-007<br/>お知らせ管理"]

  HQ001 --> HQ002 --> HQ002a
  HQ001 --> HQ003 --> HQ003a
  HQ001 --> HQ004
  HQ001 --> HQ005
  HQ001 --> HQ006
  HQ001 --> HQ007
```

## 店舗オーナー（Web）

```mermaid
flowchart TB
  SO001["SO-001<br/>店舗ダッシュボード"]
  SO002["SO-002<br/>予約カレンダー"]
  SO002a["SO-002a<br/>予約詳細"]
  SO002b["SO-002b<br/>予約作成"]
  SO003["SO-003<br/>メンバー管理"]
  SO003a["SO-003a<br/>スタッフ<br/>スケジュール設定"]
  SO004["SO-004<br/>顧客管理"]
  SO004a["SO-004a<br/>顧客詳細"]
  SO005["SO-005<br/>サブスク管理"]
  SO006["SO-006<br/>店舗PL"]
  SO007["SO-007<br/>メニュー管理"]
  SO008["SO-008<br/>営業設定"]
  SO009["SO-009<br/>回数券管理"]
  SO010["SO-010<br/>店舗情報編集"]

  SO001 --> SO002
  SO002 --> SO002a
  SO002 --> SO002b
  SO001 --> SO003 --> SO003a
  SO001 --> SO004 --> SO004a
  SO001 --> SO005
  SO001 --> SO006
  SO001 --> SO007
  SO001 --> SO008
  SO001 --> SO009
  SO001 --> SO010
```

## 事務スタッフ（Web）

```mermaid
flowchart TB
  SF001["SF-001<br/>予約カレンダー<br/>（操作限定）"]
  SF002["SF-002<br/>顧客一覧"]
  SF003["SF-003<br/>営業設定（閲覧）"]

  SF001 --> SF002
  SF001 --> SF003
```

## サービススタッフ（Web）

```mermaid
flowchart TB
  IN001["IN-001<br/>マイスケジュール"]
  IN001a["IN-001a<br/>サービス詳細"]
  IN002["IN-002<br/>顧客一覧（閲覧用）"]
  IN003["IN-003<br/>サービス完了後フロー"]

  IN001 --> IN001a
  IN001 --> IN002
  IN001a --> IN003
```

## エンドユーザー（モバイル）

```mermaid
flowchart TB
  MENU(["トップメニュー"])
  CU001["CU-001<br/>マイページ"]
  CU002["CU-002<br/>店舗選択"]
  CU003["CU-003<br/>予約"]
  CU003a["CU-003a<br/>予約確認・完了"]
  CU004["CU-004<br/>予約一覧・履歴"]
  CU005["CU-005<br/>契約・決済"]
  CU006["CU-006<br/>プロフィール"]

  MENU -->|予約する| CU002 --> CU003 --> CU003a
  MENU -->|マイページ| CU001
  MENU -->|予約履歴| CU004
  MENU -->|契約情報| CU005
  MENU -->|店舗一覧| CU002
  CU001 --> CU006
  CU004 -->|変更・キャンセル| CU003
```
