# 演習のヒント

まず各章の問いに、紙の上で答えてみてください。
次に試す操作がわからないときは、第2ヒントを開きます。
[カリキュラム](curriculum.md)から各章の演習に戻れます。

## 第1章 出荷数

**第1ヒント**　`exact` の行にカーソルを置きます。
`⊢` の右にある式のうち、`min` の左右のどちらに `stock` があるか確認します。
変更Aでは注文数を在庫数より大きくしてみてください。

<details markdown="1">
<summary>第2ヒント　引数の順序を確かめる</summary>

`#check Nat.min_le_left` と `#check Nat.min_le_right` の結果を見比べます。
引数を交換した後は、定理に渡す引数の順序も変わります。
`Nat.min_comm` が示す等式を使えば、入力をいくつも試さずに交換前後の結果を比較できます。

</details>

## 第2章 出荷数の仕様

**第1ヒント**　注文数と在庫数が `(2, 3)`、`(3, 2)`、`(3, 3)` の3件を考えます。
それぞれで「出荷数は何以下か」から「出荷数は何と等しいか」に問いを変えてみてください。

<details markdown="1">
<summary>第2ヒント　仮定を定理に渡す</summary>

`(h : ordered ≤ stock)` と書くと「注文数が在庫数以下」という前提に `h` という名前が付きます。
`#check Nat.min_eq_left` の引数の型と `h` の型を比べてください。
もう一方の前提では `Nat.min_eq_right` が使えます。

</details>

## 第3章 送料

**第1ヒント**　割引後の金額がちょうど5,000円のとき、2つの不等式の真偽は同じでしょうか。
`example : fee 4999 = 500 := by decide` のように書くと、計算で真偽が決まる具体例をLeanが検査します。

<details markdown="1">
<summary>第2ヒント　有料になる側の仮定を使う</summary>

`simp [fee, h]` は `fee` の定義を開き、仮定 `h` を使って式を簡単にします。
`h : amount < 5000` の場合は、`Nat.not_le_of_lt h` を使って `¬ 5000 ≤ amount` を渡してみてください。
`¬` は後ろの条件が成り立たないことを表します。

</details>

## 第4章 引当の成否

**第1ヒント**　3個すべてを取り置けたときには、残数が0個だと報告できます。
5個を取り置けなかったときには、成功後の残数という値はありません。
`if` のどちらの枝で `none` を返すか決めます。

<details markdown="1">
<summary>第2ヒント　成功を仮定して分岐を調べる</summary>

`unfold reserve? at h` で仮定の中の関数を展開し、`split at h` で場合を分けます。
各場合で `simp_all` を試すと、`none = some remaining` のような矛盾を解消できます。
残った自然数の足し算、引き算、大小関係には `omega` を使えます。
失敗の同値性では `simp [reserve?]` を試します。

</details>

## 第5章 在庫の内訳

**第1ヒント**　取り置いた3個は、どこから減ってどこへ移るのでしょうか。
成功時の `remaining` は第4章ですでに計算しています。
失敗時の `none` には残数がないため、操作前の状態を使います。

<details markdown="1">
<summary>第2ヒント　合計が変わらない誤実装を作る</summary>

修正した関数を使い、`holdExtra s q` が `hold s (q + 1)` を返すようにします。
合計の証明 `hold_total s` はどんな数量にも使えるので、数量に `q + 1` を渡してみます。

正しい実装の内訳は、`h : q ≤ s.free` があれば `simp [hold, reserve?, h]` で計算できます。
不足する場合には `have hn : ¬ q ≤ s.free := by omega` と書いて使います。

</details>

## 第6章 解除

**第1ヒント**　`cases a` で引当と解除に分けます。
引当には `hold_total`、解除には `split` を使います。
解除が実行されても、状態が変わらなくても、合計はどうなりますか。

<details markdown="1">
<summary>第2ヒント　合計の証明と内訳の検査を分ける</summary>

解除の証明で `simp only [step]` の次を `split <;> simp_all [total] <;> omega` にします。
`<;>` は、直前の操作で残ったすべての目標に次の操作を適用します。
次の検査を追加し、通らなければ `1 < q ∧ q ≤ s.held` のどの部分が偽になるか調べます。

```lean4
example : step ⟨2, 3⟩ (.release 1) = ⟨3, 2⟩ := by decide
```

修正後は第5章の証明と同じように、解除できる場合とできない場合のそれぞれで、分岐の条件かその否定を `simp` に渡します。

</details>

## 第7章 注文履歴

**第1ヒント**　`a :: ops` は、先頭の操作が `a`、残りが `ops` というリストです。
先頭の処理を終えたときの状態を、残りの処理の初期状態にします。

<details markdown="1">
<summary>第2ヒント　2つの通知をデータに書き出す</summary>

`run` をもう一度呼ぶとき、第1引数には `step s a`、第2引数には `ops` を渡します。
次に `.release 1` に記録された情報を列挙します。
元の通知にあった注文番号はどこに残っているでしょうか。

</details>

## 第8章 帰納法

**第1ヒント**　`ih` は残りの履歴について使える仮定です。
`rw [run]` の後で、`ih` と目標の中にある `run` の初期状態だけを抜き出し、横に並べてください。
同じ式が見つからないと、`rw [ih]` は書き換えられません。

<details markdown="1">
<summary>第2ヒント　帰納法の仮定を使える範囲を広げる</summary>

`induction ops` では `ih` が元の `s` に固定されます。
必要なのは `step s a` から始まる場合です。
`induction ops generalizing s` に変え、`ih` にどの状態を渡せるようになったかを確かめます。
残りの履歴を処理した後は、1操作についての `step_total` が使えます。

</details>

## 第9章 一括注文

**第1ヒント**　自分の仕様を保存してから読みます。
`(batch s qs).1` は受付結果、`(batch s qs).2` は処理後の状態です。
まず `[4, 3]` で1件目が成功し、2件目が失敗したとき、どの状態が返るべきかを考えます。

<details markdown="1">
<summary>第2ヒント　明細を順に処理する補題のひな型</summary>

全量を確保できる場合に限り、明細を順に処理した結果を、合計を一度に移した状態と比較します。
次のひな型を演習にコピーし、`...` を埋めます。

```lean4
theorem run_holds (s : Stock) (qs : List Nat) (h : qs.sum ≤ s.free) :
    run s (qs.map Action.hold) = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  induction qs generalizing s with
  | nil => cases s; simp [run]
  | cons q qs ih =>
    simp only [List.sum_cons] at h
    have hq : q ≤ s.free := by ...
    have ht : qs.sum ≤ s.free - q := by ...
    simp only [List.map_cons, run, step]
    rw [hold_success s q hq]
    rw [ih _ ht]
    simp only [List.sum_cons]
    congr 1 <;> omega
```

`hq` は先頭の店舗の分、`ht` は残りの店舗の分を確保できる根拠です。
`congr 1` は構造体の等式をフィールドごとの等式に分けます。
在庫の合計については、第8章で証明した `run_total` を使えます。

</details>
