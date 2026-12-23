# Typstで書くレポート・卒論

Typstの入門課題と、卒論・レポート用テンプレートを配布するサイトです。

## 公開のしかた（GitHub Pages）

1. このフォルダの中身を、リポジトリの一番上に置いてpushする。
2. リポジトリの Settings → Pages を開く。
3. Source を「Deploy from a branch」、Branch を「main」「/ (root)」にして保存する。

数分後に `https://ユーザー名.github.io/リポジトリ名/` で開けます。

## ファイル

| ファイル | 中身 |
|---|---|
| `index.html` | ホーム |
| `intro.html` | 入門（Typst × Gemini） |
| `template.html` | テンプレートの使い方 |
| `do-not-edit.typ` | 学生に配る設定ファイル |
| `guide.pdf` | 使い方のPDF版 |
| `typst-demo.mp4` | ホームに載せているデモ動画 |
| `data.csv` | 入門の課題15で使うデータ |
| `style.css` | 3ページ共通の見た目 |
| `img/` | 画像 |

テンプレートを更新するときは、`do-not-edit.typ` を同じ名前で上書きしてください。
`template.html` の見本画像と `guide.pdf` は、自動では変わりません。
