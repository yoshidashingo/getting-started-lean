# 出荷数の上限を証明する

出荷数を計算する関数をわざと書き換え、2つの実行例では見逃す誤りを見つけます。

[環境を準備する](setup.md)の手順を終えたら、VS Codeで `getting-started-lean` フォルダーを開き、[GettingStartedLean/Shipping.lean](https://github.com/yoshidashingo/getting-started-lean/blob/main/GettingStartedLean/Shipping.lean) を選びます。
以降のコマンドはすべてリポジトリのルートで実行します。

## 1. 具体的な注文で試す

関数 `shipQty` は、注文数 `ordered` と在庫数 `stock` の小さい方を返します。
どちらの引数も、0以上の整数を表す `Nat` 型です。

```lean4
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

## 2. すべての注文に共通する条件を読む

ファイルの末尾にある `theorem` は「どの注文数と在庫数についても、出荷数は在庫数以下」という条件を表しています。

```lean4
theorem shipQty_le_stock (ordered stock : Nat) :
    shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock
```

`shipQty` の定義を当てはめると、証明したい式は `min ordered stock ≤ stock` になります。
Leanには「2つの自然数の小さい方は、右側の引数以下である」という定理 `Nat.min_le_right` があります。
`exact` は、この定理に `ordered` と `stock` を渡した結果をそのまま証明に使います。

## 3. 在庫が少ないときの誤りを見つける

`shipQty` の定義を次の1行に置き換えて保存し、もう一度 `lake env lean GettingStartedLean/Shipping.lean` を実行します。

```lean4
def shipQty (ordered stock : Nat) : Nat := min ordered (max stock 3)
```

在庫が3個のときは `max stock 3` も3なので、先ほどの計算結果はどちらも変わりません。
一方、`exact` の行では `error: Type mismatch` と表示されます。
`Nat.min_le_right ordered stock` が示すのは `min ordered stock ≤ stock` です。
書き換えた関数で証明したい式は `min ordered (max stock 3) ≤ stock` なので、同じ証明は使えません。

在庫が1個ならどうなるでしょうか。
2つの `#eval` の下に次の行を加えて保存し、同じコマンドで確かめてください。

```lean4
#eval shipQty 5 1
```

在庫が1個しかないのに出荷数は3個です。
このように、条件が成り立たない具体的な入力を**反例**と呼びます。

## 4. 修正して証明を確かめる

`(max stock 3)` を `stock` に置き換えて、元の定義 `min ordered stock` に戻します。
ファイルを保存して次のコマンドを実行してください。
追加した例の出荷数が1になり、証明の検査も通れば演習は完了です。

```sh
lake build --wfail
```

この証明で保証できるのは、`shipQty` が返す値が在庫数以下であることです。
たとえば、常に0を返す関数でもこの条件は満たせます。
「在庫が十分なら注文数と同じだけ出荷する」ことを確かめるには、別の条件を書いて証明する必要があります。
