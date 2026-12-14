# Lean 4で学ぶ形式検証

プログラムが満たすべき条件をLean 4で書き、その証明をLeanに検査させるハンズオン教材です。
Leanを初めて使う方を対象にしています。

[教材サイトを開く](https://yoshidashingo.github.io/getting-started-lean/)

GitHub上でも順番に読み進められます。

1. [はじめに](docs/index.md)
2. [環境を準備する](docs/setup.md)
3. [出荷数の上限を証明する](docs/shipping.md)

## クイックスタート

[Lean公式のセットアップ手順](https://lean-lang.org/install/)に沿ってLean 4を導入し、次のコマンドを実行します。

```sh
git clone https://github.com/yoshidashingo/getting-started-lean.git
cd getting-started-lean
lake build
lake env lean GettingStartedLean/Shipping.lean
```

詳しい準備手順は[環境を準備する](docs/setup.md)を参照してください。

## 教材を追加するとき

新しい演習は [GettingStartedLean/](GettingStartedLean/) に置き、[GettingStartedLean.lean](GettingStartedLean.lean) に対応する `import` を追加します。
[GitHub Actions](.github/workflows/lean.yml) では、プルリクエストと `main` へのプッシュ時に `lake build --wfail` を実行します。
このオプションを付けると、証明を省略する `sorry` などで警告が出た場合もビルドが失敗します。
ビルド後には `lake env leanchecker` で各モジュールの宣言をLeanのカーネルに再検査させます。

教材の説明は `docs/` に置き、`mkdocs.yml` のナビゲーションにも追加します。
GitHub Pagesは、`main` のサイトビルドとLeanの検証が成功したときにのみ公開します。

## 教材サイトをローカルで確認する

[uv](https://docs.astral.sh/uv/getting-started/installation/) を用意して、リポジトリのルートで実行します。

```sh
uv run --python 3.12 --with-requirements requirements-site.txt mkdocs serve
```

表示されたローカルURLをブラウザーで開きます。
公開前のビルド確認は次のコマンドで行います。

```sh
uv run --python 3.12 --with-requirements requirements-site.txt mkdocs build --strict
```
