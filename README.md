# mail-draft（配布用）

Chromeで開いたOutlook on the webに、本人らしい文面のメール下書きを作るClaudeのプラグインです。送信は必ず本人が行います。

このリポジトリは配布専用です。開発は別の場所で行っているため、ここを直接編集しないでください。

## 入れ方（Claude デスクトップアプリ）

1. 左下の自分の名前 →「設定」→ 設定の左のメニューの「プラグイン」
2. 右上の「＋ 追加」→「マーケットプレイスを追加」→「リポジトリから追加」
3. URL に `Kishi-Satoshi/mail-draft-dist` を入れて「同期」
4. 表示された mail-draft を「インストール」

Claude Code では次の 2 行です。

```
/plugin marketplace add Kishi-Satoshi/mail-draft-dist
/plugin install mail-draft@mail-draft-dist
```

## 使い方
1. 初回：`/learn-style` で送信済みから文体を学ばせる
2. 返信：メールを開き `/mail-draft 来週火曜で了承` のように頼む（要点は省略可）
3. 文面を確認し、了承すると下書きに保存される
4. Outlookで読み直し、本人が送信する

宛先のマナー（To・Cc・Bccの使い分け、宛名、敬称、並び順）も点検し、足りない人がいれば知らせます。宛先の追加と削除は本人が行います。社内の宛名は、役職に関係なく全員「さん」です。

## 使う前の設定
- Google Chromeの通常のタブでOutlookを開く（Edgeは対象外）
- Claude in Chromeの権限は「手動で承認」にする
- Outlookの設定で、自動で既読にする機能と、開封確認への応答を切る

## 制限
- 送信ショートカットのキー操作を止める仕組みを入れています。プラグインが有効な間は、ほかのサイトでもClaudeによるCtrl+EnterとAlt+Sが止まります。
- 送信ボタンのクリックは機械的に止められません。Claudeへの指示と、手動の承認で防ぎます。
