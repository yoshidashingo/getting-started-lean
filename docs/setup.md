# 環境を準備する

Lean 4をインストールして教材をビルドし、証明を検査できる環境を整えます。

## Lean 4をインストールする

Gitを用意し、[Lean公式のセットアップ手順](https://lean-lang.org/install/)に沿ってVS CodeとLean 4拡張機能をインストールします。
拡張機能のセットアップガイドを最後まで進めてください。
ほかのエディターを使う場合は、[手動インストール手順](https://lean-lang.org/install/manual/)に沿ってLeanのバージョン管理ツール `elan` を導入します。

## 教材を取得してビルドする

新しいターミナルを開き、次のコマンドを実行します。
すでにクローンしている場合は、リポジトリのルートで `lake build` から始めます。

```sh
git clone https://github.com/yoshidashingo/getting-started-lean.git
cd getting-started-lean
lake build
```

初回は `elan` が [lean-toolchain](https://github.com/yoshidashingo/getting-started-lean/blob/main/lean-toolchain) で指定したバージョンのLeanをダウンロードします。
続いて、Leanのビルドツール **Lake** が教材をビルドします。
`Build completed successfully` と表示されたら準備完了です。

準備ができたら、[学習の進め方](curriculum.md#学習の進め方)を読んでから、[出荷数の上限を証明する](shipping.md)へ進みます。
