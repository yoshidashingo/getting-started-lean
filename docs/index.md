# Lean 4で学ぶ形式検証

在庫が3個のときに5個の注文が入ったら、出荷するのは3個です。
では、注文数と在庫数がいくつでも、**出荷数が在庫数を超えない**ことをどう確かめればよいでしょうか。

## 出荷数を計算してみる

注文数と在庫数の小さい方を出荷する関数を考えます。
注文数を5個のまま、在庫数を3個から1個に減らすと、出荷数も1個に変わります。

<div class="shipment" hidden>
  <div class="quantities">
    <label>注文数 <input id="ordered" type="range" min="0" max="8" value="5"><span>5個</span></label>
    <label>在庫数 <input id="stock" type="range" min="0" max="8" value="3"><span>3個</span></label>
  </div>
  <div class="result">
    <div class="boxes" aria-hidden="true"></div>
    <output for="ordered stock" aria-live="polite"></output>
  </div>
</div>

## 実行例から証明へ

具体的な数を入れて試すと、その注文に対して何個を出荷するかがわかります。
ところが、試した範囲では期待どおりに動く関数でも、別の入力で在庫を超えて出荷してしまうかもしれません。

このハンズオンでは、プログラムが満たすべき条件をLean 4で書き、その証明をLeanに検査させる**形式検証**を学びます。
途中で関数をわざと書き換え、2つの実行例では見逃す誤りを見つけます。

## ハンズオンの進め方

1. [環境を準備する](setup.md)　Lean 4をインストールし、教材を手元でビルドします。
2. [出荷数の上限を証明する](shipping.md)　証明を読み、関数を書き換えて反例を探し、修正します。
