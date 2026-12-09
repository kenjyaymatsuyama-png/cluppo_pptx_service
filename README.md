# cluppo-template

このリポジトリは、Cluppo関連リポジトリを新規作成する際に使用するテンプレートリポジトリです。

## 目的

開発メンバーが共通の基準で開発・確認・レビューを行えるようにするため、共通開発ルール、AI活用ルール、レビュー観点、Cursor用ルールをあらかじめ用意します。

新規リポジトリ作成時に毎回手動でルールを追加するのではなく、本テンプレートを利用することで、最初から開発ルールとAI活用ルールが入った状態で開始できるようにします。

## ルールの整理方針

ルールは以下の階層で整理します。

1. 共通開発ルール
2. Cluppo用ルール
3. Cluppo派生案件ごとのルール
4. カリルネなど別プロジェクトへ応用するルール

まずは会社・チームとして共通で使える開発ルールを土台とし、そのうえでプロジェクトごとの仕様や技術構成に合わせたルールを追加します。

## 含まれる内容

- 共通開発ルール
- 共通AI活用ルール
- Cursor用ルール
- プロンプトテンプレート
- レビュー観点
- PRテンプレート
- .cursorignore
- .gitignore

## 共通AI活用ルールの位置づけ

AI を使う開発では、以下を必ず確認してください。

- **AI を使う前に** `docs/common-ai-usage-rules.md` を確認する
- **Cursor へ依頼する場合は** `docs/common-prompt-template.md` を使用する
- **作業後は** `docs/common-review-checklist.md` で自己レビューする
- **新規メンバーの OJT** にも本ルール群を使用する

## 利用順

新規メンバーや作業開始時は、以下の順で確認してください。

1. `README.md`（本ドキュメント）
2. `docs/common-development-rules.md` を確認する
3. `docs/common-ai-usage-rules.md` を確認する
4. `docs/common-prompt-template.md` を使って Cursor へ依頼する
5. `docs/common-review-checklist.md` で自己レビューする
6. `.github/pull_request_template.md` に沿って Pull Request を作成する

## 今後追加予定

- Cluppo用ルール
- Cluppo派生案件用ルール
- カリルネ用ルール
- Firebase / Firestore / Functions / Hosting に関するプロジェクト別ルール

## 起動手順（MVP UI / Flutter Web）

### 前提環境

- Flutter SDK（Web 有効）
- Chrome 等のブラウザ

### 依存パッケージ取得

```bash
flutter pub get
```

### ローカル起動（Flutter Web）

```bash
flutter run -d chrome
```

### 静的解析・テスト・ビルド確認

```bash
dart analyze
flutter test
flutter build web
```

> ※現時点（MVP）は UI のみのダミー実装です。Python PPT 生成 API・Firebase・認証とは未連携です。

