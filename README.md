# Lean 4で学ぶ形式検証

プログラムが満たすべき条件をLean 4で書き、その証明をLeanに検査させるハンズオン教材です。
証明の対象はLeanで書いたモデルで、別の言語の本番コードを直接検査するものではありません。
Leanを初めて使う方を対象にしています。

[教材サイトを開く](https://yoshidashingo.github.io/getting-started-lean/)

[カリキュラム](docs/curriculum.md)には、準備と全9章の学習目標、演習、完了条件、参考教材へのリンクがあります。
出荷数の上限から一括注文の受付まで、各章で誤実装や証明の失敗を再現し、仕様を見直します。

1. [はじめに](docs/index.md)と[環境を準備する](docs/setup.md)を読みます。
2. [学習の進め方](docs/curriculum.md#学習の進め方)で、検証メモに残すことと[演習ファイルの使い方](docs/curriculum.md#演習ファイルの使い方)を確かめます。
3. [第1章の詳しい手順](docs/shipping.md)に沿って、[演習ファイル](docs/exercises/)のコピーで実験します。
4. 各章の[段階的なヒント](docs/hints.md)を必要に応じて開き、最後に[検証メモ](docs/answers.md)と[解答コード](GettingStartedLean/Answers/)を参照します。

## クイックスタート

[Lean公式のセットアップ手順](https://lean-lang.org/install/)に沿ってLean 4を導入し、次のコマンドを実行します。

```sh
git clone https://github.com/yoshidashingo/getting-started-lean.git
cd getting-started-lean
lake build
lake env lean GettingStartedLean/Shipping.lean
```

リポジトリのルートに `Practice` を作り、`docs/exercises/Ch01.lean` をコピーします。
手元の演習はファイル単位で検査します。

```sh
lake env lean -DwarningAsError=true Practice/Ch01.lean
```

`lake build` の対象は教材本体と解答例です。
GitHub Actionsは別の手順で配布用の `docs/exercises/*.lean` も検査します。受講者の `Practice/` と、まだ書いていない証明の完成度は各章の手順で確かめます。
第5章以降の演習は前章の解答を読み込むので、各章を独立して進められます。

## 最終課題を教材と一緒に検査する

第9章の提出物を固定の受け入れ例と4つの条件で採点するには、[任意演習](docs/answers.md#固定の採点条件を使う任意演習)に沿って `bash docs/assessment/check-ch09.sh Practice/Ch09.lean` を実行します。

第9章の提出物もカーネルで再検査する場合、完成した `Practice/Ch09.lean` を `GettingStartedLean/Submission.lean` にコピーします。
解答例と名前が衝突しないよう、コピーの冒頭と末尾の `namespace GettingStartedLean` と `end GettingStartedLean` の名前をそれぞれ `GettingStartedLean.Submission` に変更します。
[GettingStartedLean.lean](GettingStartedLean.lean) の末尾に `import GettingStartedLean.Submission` を加えて、次の2行を実行します。

```sh
lake build --wfail
lake env leanchecker
```

## 教材を追加するとき

新しい演習は [docs/exercises/](docs/exercises/) に、解答例は [GettingStartedLean/Answers/](GettingStartedLean/Answers/) に置きます。
[GettingStartedLean.lean](GettingStartedLean.lean) に解答モジュールの `import` を追加します。
教材サイトは `pymdownx.snippets` を使い、解答のLeanファイルを [docs/answers.md](docs/answers.md) に読み込みます。
演習の配布版をまとめて確認するには、`lake build` の後で `bash .github/scripts/check-exercises.sh` を実行します。検査する本数とファイル名が表示され、対象が一つもない場合や、警告やエラーが出たファイルがある場合は失敗します。

[GitHub Actions](.github/workflows/lean.yml) では、プルリクエストと `main` へのプッシュ時に `lake build --wfail` を実行します。
このオプションを付けると、証明を省略する `sorry` などで警告が出た場合もビルドが失敗します。
ビルド後には `lake env leanchecker` で各モジュールの宣言をLeanのカーネルに再検査させます。
配布用の演習は同じCIで `lake env lean -DwarningAsError=true` を使ってファイルごとに検査します。
第9章の固定採点では、解答例の合格を `bash docs/assessment/check-ch09.sh GettingStartedLean/Answers/Ch09.lean` で、`docs/assessment/` の誤答例が想定した理由で不合格になることを `bash .github/scripts/check-rejected.sh` で確かめます。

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

## ライセンス

[MITライセンス](LICENSE)です。
