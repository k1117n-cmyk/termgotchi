# Term-gotchi

[![CI](https://github.com/k1117n-cmyk/termgotchi/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/k1117n-cmyk/termgotchi/actions/workflows/ci.yml)
![Shell](https://img.shields.io/badge/shell-zsh-89e051)
![Platform](https://img.shields.io/badge/platform-macOS%20%7C%20Linux-lightgrey)
![Language](https://img.shields.io/badge/language-Shell-89e051)

Term-gotchi は `zsh` 向けのターミナルコンパニオンです。  
普段のコマンドライン作業を、英語学習の雰囲気を持った軽い育成ゲームに変えます。

## デモ

![Term-gotchi の動作デモ](assets/termgotchi-demo.gif)

[English README](./README.md)

## クイックスタート

`git`、`zsh`（`zsh/system` が使える環境）、`jq` が必要です。

```sh
git clone https://github.com/k1117n-cmyk/termgotchi.git && cd termgotchi && zsh ./install.zsh
```

新しい `zsh` を開いて、コンパニオンの姿とステータスを確認しましょう。

```sh
tg_status
```

## 主な機能

- **普段の作業で育成**　コマンドを使うと経験値がたまり、Mood が 80 まで回復します。80 を超えている場合はその値を維持します。長く放置すると Mood が下がることがあります。
- **5段階の進化**　レベルと使ったコマンドの種類に応じて、`egg` → `sprout` → `buddy` → `builder` → `sage` と進化します。`builder` では `tg_build`、`sage` では `tg_study` が使えます。
- **お世話と英語学習**　`tg_feed` で食事、`tg_clean` で掃除、`tg_train` でトレーニングができます。`tg_talk` では英語のフレーズと会話例を学べます。
- **成長の記録**　`tg_status` で現在の姿とステータス、`tg_history` で最近の成長履歴を確認できます。
- **バックアップと移行**　`tg_export` と `tg_import` で育成データを別の端末に移せます。

## コンセプト

- 普段のターミナル作業が成長の入力になる
- コンパニオンは英語コマンドに反応する
- コマンドの種類と継続利用でレベルアップや進化が進む
- ターミナルの実用性は維持し、既存の shell ワークフローを壊さない

## インストール

GitHub から clone した場合:

1. `zsh` と `jq` が使えることを確認する
2. リポジトリのルートで `zsh ./install.zsh` を実行する
3. 新しい shell を開くか、`source ~/.zshrc` を実行する
4. `tg_version` と `tg_status` で確認する

Release パッケージを使う場合:

1. `termgotchi-<version>.tar.gz` または `termgotchi-<version>.zip` をダウンロードして展開する
2. 展開したディレクトリに移動する
3. `zsh ./install.zsh` を実行する
4. 新しい shell を開くか、`source ~/.zshrc` を実行する
5. `tg_version` と `tg_status` で確認する

## アンインストール

1. リポジトリのルートで `zsh ./uninstall.zsh` を実行する
2. 新しい shell を開く

## 安全性に関するメモ

- インストール時の書き込み先は `~/.termgotchi/` 配下と、`~/.zshrc` への保護付き 1 行の追記だけ
- フック登録は対話的な `zsh` でのみ行う
- 受動成長では `tg_*`、`source`、`.`、`alias`、`autoload`、`history`、`setopt`、`export` などの shell メタコマンドに加え、`command`、`builtin`、`noglob` などのラッパー接頭辞を除外する
- state 書き込みは一時ファイル経由 + `mv` で行う
- インストーラが壊れた `state.json` を見つけた場合は、`~/.termgotchi/backup/` に退避して再生成する
- インストーラの終了コード `24` は、無効な state ファイルを退避したうえで復旧に成功したことを意味する
- `tg_status` は、現在の状態要約より直近イベントの方が有益な場合に `Recent:` 行を表示することがある
- `tg_history` は、`state.json` 内のローカルな `recent_events` 成長ログを読み出す
- `tg_import` は取り込み前に JSON を検証し、既存 state を `~/.termgotchi/backup/` に退避する

## 手動バックアップと移行

Term-gotchi はクラウド同期を自動では行いません。  
別の Mac / PC に状態を移したい場合は、`state.json` だけを明示的に書き出して取り込みます。

```sh
tg_export ~/Desktop/termgotchi-state.json
tg_import ~/Desktop/termgotchi-state.json
```

`tg_export` は引数なしの場合、カレントディレクトリに `termgotchi-state.<timestamp>.json` を作成します。  
`tg_import` は指定ファイルを検証してから現在の state をバックアップし、取り込みます。引数なしの場合は、カレントディレクトリ、`~/Desktop`、`~/Downloads` から候補を探し、1件だけ見つかればそのファイルを取り込みます。

## ディレクトリ構成

```text
termgotchi/
  README.md
  README.ja.md
  install.zsh
  uninstall.zsh
  termgotchi.zsh
  art/
    egg.txt
    sprout.txt
    buddy.txt
    builder.txt
    sage.txt
  docs/
    spec.md
    architecture.md
    implementation-plan.md
```

## ドキュメント

- [`README.md`](./README.md): English README
- [`docs/spec.md`](./docs/spec.md): プロダクト仕様と挙動仕様
- [`docs/architecture.md`](./docs/architecture.md): インストールと実行時の構成
- [`docs/implementation-plan.md`](./docs/implementation-plan.md): MVP の段階と実装順
- [`docs/porting-manual.md`](./docs/porting-manual.md): 他の Mac / PC へ移す手順
- [`docs/tg-talk-examples.md`](./docs/tg-talk-examples.md): workplace-English lesson examples

## 配布パッケージ

GitHub Releases に置くためのポータブルパッケージを作成できます。

```sh
zsh ./scripts/package.zsh
```

作成されるもの:

- `dist/termgotchi-<version>/`
- `dist/termgotchi-<version>.tar.gz`
- `dist/termgotchi-<version>.zip`
- `dist/termgotchi-<version>.checksums.txt`

パッケージには、ランタイム、インストーラ、アンインストーラ、ASCII アート、デモ GIF、主要ドキュメントが入ります。

## 対象外の機能

- 複数 shell 対応
- 完全な TUI
- クラウド同期
- 高度な AI 会話
- 複雑な性格分岐
- 単純な形態進化を超える種族分岐

## 設計上の制約

- まずは `zsh` を優先する
- `.zshrc` への変更は最小限にする
- ユーザーの shell function を直接上書きしない
- state 処理が壊れたら安全側に倒す
- データは `~/.termgotchi/` に置く

## 関連記事

- [Term-gotchi: zshで育てるミニペットアプリ](https://pc-fan.net/term-gotchi-zsh-mini-pet-app/)
- [Term-gotchi 成長記録: shell hook から buddy まで](https://pc-fan.net/term-gotchi-growth-history/)
- [Term-gotchi tg_talk: ターミナルで英語練習](https://pc-fan.net/term-gotchi-tg-talk-english-practice/)
- [Term-gotchi を Git / GitHub で配布する](https://pc-fan.net/term-gotchi-git-github-distribution/)
