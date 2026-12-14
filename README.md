# Lean 4で学ぶ形式検証

在庫が3個のときに5個の注文が入ったら、出荷するのは3個です。
では、注文数と在庫数がいくつでも、出荷数が在庫数を超えないことをどう確かめればよいでしょうか。

このハンズオンでは、プログラムが満たすべき条件をLean 4で書き、その証明をLeanに検査させる**形式検証**を学びます。
最初の演習では、出荷数を計算する関数をわざと書き換え、2つの実行例では見逃す誤りを見つけます。
Leanを初めて使う方を対象にしています。

## 環境を準備する

Gitを用意し、[Lean公式のセットアップ手順](https://lean-lang.org/install/)に沿ってVS CodeとLean 4拡張機能をインストールします。
拡張機能のセットアップガイドを最後まで進めてください。
ほかのエディターを使う場合は、[手動インストール手順](https://lean-lang.org/install/manual/)に沿ってLeanのバージョン管理ツール `elan` を導入します。

新しいターミナルを開き、次のコマンドを実行します。
すでにクローンしている場合は、リポジトリのルートで `lake build` から始めます。

```sh
git clone https://github.com/yoshidashingo/getting-started-lean.git
cd getting-started-lean
lake build
```

初回は `elan` が [lean-toolchain](lean-toolchain) で指定したバージョンのLeanをダウンロードします。
続いて、Leanのビルドツール **Lake** が教材をビルドします。
`Build completed successfully` と表示されたら準備完了です。

## 出荷数の上限を確かめる

VS Codeで `getting-started-lean` フォルダーを開き、[GettingStartedLean/Shipping.lean](GettingStartedLean/Shipping.lean) を選びます。
以降のコマンドはすべてリポジトリのルートで実行します。

### 1. 具体的な注文で試す

関数 `shipQty` は、注文数 `ordered` と在庫数 `stock` の小さい方を返します。
どちらの引数も、0以上の整数を表す `Nat` 型です。

```lean
def shipQty (ordered stock : Nat) : Nat := min ordered stock
```

次のコマンドでファイルを検査すると、`#eval` の行に書いた式の計算結果も表示されます。

```sh
lake env lean GettingStartedLean/Shipping.lean
```

| 式 | 注文数 | 在庫数 | 出荷数 |
| --- | ---: | ---: | ---: |
| `#eval shipQty 5 3` | 5 | 3 | 3 |
| `#eval shipQty 2 3` | 2 | 3 | 2 |

### 2. すべての注文に共通する条件を読む

ファイルの末尾にある `theorem` は「どの注文数と在庫数についても、出荷数は在庫数以下」という条件を表しています。

```lean
theorem shipQty_le_stock (ordered stock : Nat) :
    shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock
```

`shipQty` の定義を当てはめると、証明したい式は `min ordered stock ≤ stock` になります。
Leanには「2つの自然数の小さい方は、右側の引数以下である」という定理 `Nat.min_le_right` があります。
`exact` は、この定理に `ordered` と `stock` を渡した結果をそのまま証明に使います。

### 3. 在庫が少ないときの誤りを見つける

`shipQty` の定義を次の1行に置き換えて保存し、もう一度 `lake env lean GettingStartedLean/Shipping.lean` を実行します。

```lean
def shipQty (ordered stock : Nat) : Nat := min ordered (max stock 3)
```

在庫が3個のときは `max stock 3` も3なので、先ほどの計算結果はどちらも変わりません。
一方、`exact` の行では `error: Type mismatch` と表示されます。
`Nat.min_le_right ordered stock` が示すのは `min ordered stock ≤ stock` です。
書き換えた関数で証明したい式は `min ordered (max stock 3) ≤ stock` なので、同じ証明は使えません。

在庫が1個ならどうなるでしょうか。
2つの `#eval` の下に次の行を加えて保存し、同じコマンドで確かめてください。

```lean
#eval shipQty 5 1
```

在庫が1個しかないのに出荷数は3個です。
このように、条件が成り立たない具体的な入力を**反例**と呼びます。

最後に `(max stock 3)` を `stock` に置き換えて、元の定義 `min ordered stock` に戻します。
ファイルを保存して次のコマンドを実行してください。
追加した例の出荷数が1になり、証明の検査も通れば演習は完了です。

```sh
lake build --wfail
```

この証明で保証できるのは、`shipQty` が返す値が在庫数以下であることです。
たとえば、常に0を返す関数でもこの条件は満たせます。
「在庫が十分なら注文数と同じだけ出荷する」ことを確かめるには、別の条件を書いて証明する必要があります。

## 教材を追加するとき

新しい演習は [GettingStartedLean/](GettingStartedLean/) に置き、[GettingStartedLean.lean](GettingStartedLean.lean) に対応する `import` を追加します。
[GitHub Actions](.github/workflows/lean.yml) では、プルリクエストと `main` へのプッシュ時に `lake build --wfail` を実行します。
このオプションを付けると、証明を省略する `sorry` などで警告が出た場合もビルドが失敗します。
ビルド後には `lake env leanchecker` で各モジュールの宣言をLeanのカーネルに再検査させます。
