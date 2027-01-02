# 出荷数の上限を証明する

倉庫で出荷数を決める関数に、2通りの変更を加えます。
同じエラーが出たとき、どちらも実装を元に戻すべきでしょうか。

[環境を準備する](setup.md)の手順を終えたら、VS Codeで `getting-started-lean` フォルダーを開きます。
リポジトリのルートに `Practice` フォルダーを作り、[演習 Ch01.lean](exercises/Ch01.lean) を `docs/exercises/` から `Practice/` にコピーします。
以降はコピーを編集し、コマンドはリポジトリのルートで実行します。

気づいたことは、コピーの末尾に `-- ` で始まるコメントを足して**検証メモ**に残します。
書くのは「見つけた反例」「その誤りを検出する条件」「まだ保証できないこと」の3つです。
証明のひな型はコメントのままでも検査が通るので、検査の成功だけで完了とせず、[カリキュラムの完了条件](curriculum.md#第1章-出荷数の上限を証明する)と照らし合わせてください。

## 1. 具体的な注文で試す

注文数 `ordered` と在庫数 `stock` の小さい方を出荷します。
どちらの引数も、0以上の整数を表す `Nat` 型です。
`def` で関数に名前を付け、`:=` の右に返す値を書きます。

```lean4
def shipQty (ordered stock : Nat) : Nat := min ordered stock
```

`#eval` は具体的な入力で式を計算します。
まず3例の結果を予想し、次のコマンドでファイルを検査します。

```sh
lake env lean -DwarningAsError=true Practice/Ch01.lean
```

| 式 | 注文数 | 在庫数 | 最初の出荷数 |
| --- | ---: | ---: | ---: |
| `#eval shipQty 5 3` | 5 | 3 | 3 |
| `#eval shipQty 2 3` | 2 | 3 | 2 |
| `#eval shipQty 5 1` | 5 | 1 | 1 |

出力には `#check` で調べた定理の型も含まれます。
この後は変更のたびにファイルを保存し、同じコマンドを実行します。

## 2. 証明したい式と手元の定理を比べる

`theorem` は、どの注文数と在庫数についても、出荷数が在庫数以下になることを表しています。

```lean4
theorem shipQty_le_stock (ordered stock : Nat) : shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock
```

`by` の直後にカーソルを置くと、VS CodeのLean Infoviewに証明の状態が表示されます。
`⊢` の右側にある、これから証明する式を**ゴール**と呼びます。
`shipQty` の定義を当てはめると、ゴールは `min ordered stock ≤ stock` です。

Leanには「2つの自然数の小さい方は、右側の引数以下である」という定理 `Nat.min_le_right` があります。
`exact` は、この定理に `ordered` と `stock` を渡した結果をそのまま証明として使います。

## 3. 在庫が少ないときの計算を変える

`shipQty` の定義だけを次の1行に置き換えます。

```lean4
def shipQty (ordered stock : Nat) : Nat := min ordered (max stock 3)
```

`exact` の行に `Type mismatch` と表示されたら、エラーの中で手元の定理が示す式と、Leanが要求する式を探します。
どちらの式に `max stock 3` が含まれていますか。

次に、最初の2例の結果と3例目の結果を変更前と比べます。
在庫を超えて出荷する入力を見つけたら、注文数、在庫数、実際の出荷数を検証メモに残します。
このように、ある条件が成り立たない具体的な入力を**反例**と呼びます。
元の定義に戻し、検査が通ることを確かめてから次に進んでください。

## 4. 引数を交換する

今度は `min` に渡す2つの値を入れ替えます。
証明はまだ変更しません。

```lean4
def shipQty (ordered stock : Nat) : Nat := min stock ordered
```

同じエラーが表示されても、3例の結果はどうでしょうか。
`#check Nat.min_le_left` の出力を読み、在庫が `min` の左右のどちらにあるかに合わせて `exact` の行を直します。
続いて、末尾の `example` の2行から先頭の `-- ` を外し、`...` を埋めます。
`Nat.min_comm` を使い、すべての注文で元の実装と同じ出荷数になることを証明してください。

## 5. 修正の根拠を説明する

検査をもう一度実行し、3つの出荷数と2つの証明を確かめます。
「在庫を最低3個とみなす変更」と「引数を交換する変更」のそれぞれで、何を根拠にどこを直したか、検証メモに書いてください。
さらに、出荷数の上限を守っていても、出荷数が少なすぎることはないか考えます。

**参考教材**　[Theorem Proving in Lean 4 §5.2](https://lean-lang.org/theorem_proving_in_lean4/Tactics/#basic-tactics)で `exact` の使い方を、[Mathematics in Lean 日本語訳 §1.2](https://s-taiga.github.io/MIL_ja/C01_Introduction.html#id3)で証明の状態を追う方法を確認できます。

[第1章のヒント](hints.md#第1章-出荷数)　[解答例](answers.md#第1章-出荷数)　[第2章へ進む](curriculum.md#第2章-出荷数が少なすぎる実装を見抜く)
