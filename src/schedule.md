# プロジェクトスケジュール（ガントチャート）

## 全体スケジュール

API-first 開発とチーム並列開発を組み合わせ、**約7.5ヶ月**で全機能をリリースする。

```mermaid
---
config:
  gantt:
    topAxis: true
---
gantt
    title サンプル SaaS プラットフォーム 全体スケジュール
    dateFormat YYYY-MM-DD
    axisFormat %Y/%m

    section Phase 0: API設計
    APIスキーマ設計+OpenAPI spec           :p0_api,    2026-04-01, 1w
    モックサーバー構築                      :p0_mock,   after p0_api, 3d
    API設計完了                            :milestone, m0, 2026-04-11, 0d

    section Phase 1: 基盤+予約
    インフラ・CI/CD・DB構築               :p1_infra,  2026-04-07, 2w
    FEモック開発開始                       :p1_femock, 2026-04-14, 7w
    認証基盤                              :p1_auth,   after p1_infra, 2w
    店舗・顧客・スタッフ API              :p1_core,   after p1_auth, 3w
    予約コア（API+UI）                    :p1_book,   after p1_core, 2w
    月額課金                              :p1_stripe, after p1_core, 3w
    店舗ダッシュボード                     :p1_dash,   after p1_stripe, 1w
    Phase 1 結合テスト                     :p1_test,   after p1_dash, 1w
    Phase 1 完了                           :milestone, m1, 2026-06-26, 0d

    section Phase 2: 決済拡張+PL
    回数券・グループサービス              :p2_ticket, 2026-06-16, 3w
    PL管理・KPI                           :p2_pl,     2026-06-16, 3w
    複数店舗共有・売上分配                 :p2_share,  after p2_ticket, 2w
    ロイヤリティ計算                      :p2_royal,  after p2_share, 2w
    CSV出力                               :p2_csv,    after p2_pl, 2w
    Phase 2 結合テスト                     :p2_test,   after p2_royal, 1w
    Phase 2 完了                           :milestone, m2, 2026-08-31, 0d

    section Phase 3: 通知+連携
    メッセージング基盤・通知              :p3_line,   2026-08-17, 2w
    リマインド通知                        :p3_remind, after p3_line, 1w
    口コミ促進・お知らせ                   :p3_review, after p3_remind, 2w
    ビデオ通話連携・カレンダー同期         :p3_zoom,   2026-08-17, 3w
    Phase 3 結合テスト                     :p3_test,   after p3_review, 1w
    Phase 3 完了                           :milestone, m3, 2026-10-15, 0d

    section Phase 4: 本部統合+リリース
    本部ダッシュボード・KPI比較            :p4_hq,     2026-09-28, 3w
    ロイヤリティ管理・PL一元管理画面       :p4_mgmt,   2026-09-28, 3w
    総合テスト・UAT                        :p4_uat,    after p4_hq, 2w
    バグ修正・リリース準備                 :p4_fix,    after p4_uat, 1w
    全機能リリース                         :milestone, m4, 2026-11-30, 0d
```

## 開発方針

### 並列化戦略

| 手法 | 概要 |
|------|------|
| **API-first開発** | 開発初週にAPIスキーマを確定しモックサーバーを構築。フロントエンドはバックエンド完成を待たずに開発を開始 |
| **Phase間オーバーラップ** | 各Phaseの後半で次Phaseの依存しないタスクに先行着手 |
| **チーム別並列開発** | バックエンドAPI / ユーザー向けFE / 管理系FE の3ストリームを同時進行 |
| **テスト自動化** | TDD + CI自動テストにより結合テスト期間を最小化 |

## チーム別並列スケジュール

```mermaid
---
config:
  gantt:
    topAxis: true
---
gantt
    title チーム別タスク割当（並列開発）
    dateFormat YYYY-MM-DD
    axisFormat %Y/%m

    section BE: APIコア
    DB設計・マイグレーション               :be1_1, 2026-04-08, 2w
    認証API（JWT+RBAC）                    :be1_2, after be1_1, 2w
    店舗・営業設定 API                     :be1_3, after be1_2, 2w
    顧客CRUD・ステータス遷移 API           :be1_4, after be1_2, 2w
    予約API（空き枠計算・CRUD）            :be1_5, after be1_3, 3w
    グループサービス・回数券API            :be1_6, after be1_5, 3w
    複数店舗共有・売上分配                 :be1_7, after be1_6, 2w
    メッセージング基盤                     :be1_8, after be1_7, 2w
    リマインド・通知バッチ                 :be1_9, after be1_8, 2w

    section BE: 決済・バッチ
    決済サービスセットアップ               :be2_1, 2026-04-22, 1w
    月額Subscription API                   :be2_2, after be1_4, 3w
    月額自動課金バッチ                     :be2_3, after be2_2, 2w
    返金・課金失敗ハンドリング             :be2_4, after be2_3, 1w
    ロイヤリティ計算                       :be2_5, after be1_7, 2w
    PL管理・KPI集計API                     :be2_6, 2026-06-16, 3w
    CSV出力API                             :be2_7, after be2_6, 1w

    section FE: ユーザー向け
    認証フロー                             :fe1_1, 2026-04-15, 2w
    店舗選択画面                           :fe1_2, after fe1_1, 1w
    予約画面                               :fe1_3, after fe1_2, 3w
    マイページ                             :fe1_4, after fe1_3, 2w
    予約一覧・履歴                         :fe1_5, after fe1_4, 1w
    契約・決済情報                         :fe1_6, after fe1_5, 1w
    プロフィール設定                       :fe1_7, after fe1_6, 1w

    section FE: 管理系Web
    管理系認証UI                           :fe2_1, 2026-04-15, 2w
    店舗管理画面                           :fe2_2, after fe2_1, 2w
    顧客管理画面                           :fe2_3, after fe2_2, 2w
    予約カレンダー                         :fe2_4, after fe2_2, 3w
    手動予約・変更キャンセル               :fe2_5, after fe2_4, 2w
    店舗ダッシュボード                     :fe2_6, after fe2_3, 2w
    PL管理・KPI画面                        :fe2_7, 2026-06-16, 3w
    回数券・メニュー管理画面               :fe2_8, after fe2_7, 2w
    本部ダッシュボード                     :fe2_10, 2026-09-28, 2w
    全店舗KPI・PL画面                      :fe2_11, after fe2_10, 2w

    section インフラ・QA
    モノレポ・CI/CD構築                    :inf_1, 2026-04-01, 2w
    Docker Compose・ステージング環境       :inf_2, after inf_1, 1w
    テスト自動化基盤                       :inf_3, after inf_2, 2w
    Phase 1 結合テスト                     :qa_1,  2026-06-23, 1w
    Phase 2 結合テスト                     :qa_2,  2026-08-24, 1w
    Phase 3 結合テスト                     :qa_3,  2026-10-05, 1w
    総合テスト・UAT                        :qa_4,  2026-10-26, 3w
    バグ修正・リリース準備                 :qa_5,  after qa_4, 2w
```

## マイルストーン

```mermaid
---
config:
  gantt:
    topAxis: true
---
gantt
    title マイルストーン一覧
    dateFormat YYYY-MM-DD
    axisFormat %Y/%m

    section マイルストーン
    Phase 1 完了: 予約+月額課金稼働         :milestone, 2026-06-30, 0d
    Phase 2 完了: 回数券+PL管理稼働         :milestone, 2026-08-31, 0d
    Phase 3 完了: 通知+連携稼働             :milestone, 2026-10-15, 0d
    Phase 4 完了: 全機能リリース             :milestone, 2026-11-30, 0d
```

## リスクと対策

| リスク | 影響度 | 対策 |
|--------|--------|------|
| 決済サービス審査の遅延 | 高 | 早期に申請開始。テスト環境で並行開発 |
| モバイルUI の制約 | 中 | 開発初期にPoC実施。フォールバックUI設計 |
| Phase間オーバーラップによる手戻り | 中 | APIスキーマを先行確定。Contract Testingで互換性検証 |
| チーム間コミュニケーションコスト | 中 | 週次デモ + 日次スタンドアップ |
