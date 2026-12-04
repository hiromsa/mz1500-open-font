# mz1500-open-font

シャープ MZ-1500 / MZ-700 向けの**クリーンルーム互換 CG フォント ROM（`FONT.ROM`, 4,096 バイト）**と専用 Web フォントエディタです。
純正 ROM イメージを一切参照・コピーせずゼロから作成した 8×8 ドットフォントを、**MIT ライセンス（商用利用・同人ハード組み込み・改変・再配布可、無保証）**で公開しています。

> 本プロジェクトはシャープ株式会社とは無関係の独自実装です。「MZ-1500」「MZ-700」は対象互換機を示す説明的表記です。

---

## 位置づけとモニタ ROM

モニタ ROM（`IPL.ROM` / `EXT.ROM`）本体とは独立した CG フォント単体プロジェクトとして管理しています。

- **関連モニタ ROM プロジェクト**：[hiromsa/mz1500-open-monitor](https://github.com/hiromsa/mz1500-open-monitor)
  - MZ-1500 を純正 ROM ゼロで起動する場合は、上記リポジトリの `IPL.ROM` + `EXT.ROM` と本リポジトリの `FONT.ROM` を組み合わせて使用してください。
  - 機能的に独立しているため、純正モニタ ROM ＋本 `FONT.ROM`、あるいはオープンモニタ ＋ 純正 `FONT.ROM` の組み合わせでも動作します。

---

## ROM 仕様（[roms/FONT.ROM](roms/FONT.ROM)）

- **サイズ**：4,096 バイト（512 文字 × 8 バイト／文字、各行 MSB=左端ドット）
- **Page 0 (`$000–$7FF`, 属性 bit7=0 / CG-I)**：英大文字・数字・記号・カタカナ・罫線・セミグラフィック（256 スロット）
- **Page 1 (`$800–$FFF`, 属性 bit7=1 / CG-II)**：英小文字・数字・記号・ひらがな・共有パターン（256 スロット）
- **互換範囲・注意点**：
  - 起動画面・サブモニタ・`MZ-5Z001 BASIC`（英数・記号・カタカナ・ひらがな・標準枠線・セミグラフィック）および主要市販ゲームでの可読性・レイアウトを確認しています。
  - ディスプレイコード表に沿って新規デザインしているため、**すべての特殊記号・絵柄キャラクタのドットが純正と同一ではありません**。
  - 特に **MZ-700 は標準で PCG を持たず CG-ROM の絵柄記号をグラフィック代用するソフトが多い**ため、MZ-700 用ソフトでは一部記号の見た目が純正と異なる場合があります（必要に応じて下のフォントエディタで 1 文字単位で調整可能です）。

---

## クリーンルーム開発方針

- 純正 `FONT.ROM` のバイナリやフォントデータを参照・転記しない。
- グリフはすべて [src/gen_font.py](src/gen_font.py) 内のテキスト配列として定義し、プログラムから `roms/FONT.ROM` を生成する。
- フォントエディタで比較用に読み込んだ参照 ROM データはブラウザ側の `localStorage` にのみ保持し、本リポジトリには一切保存しない。

---

## ビルド・テスト方法

Python 3 のみで生成と検証が行えます（外部パッケージ不要）。

### Windows (PowerShell)
```powershell
.\build.ps1
```

`roms/FONT.ROM`（4,096B）を生成し、同期ラウンドトリップテスト（[tools/font_editor/test_font_sync.py](tools/font_editor/test_font_sync.py)）およびバイナリサイズ検証を実行します。

### その他環境
```sh
python3 src/gen_font.py
python3 tools/font_editor/test_font_sync.py
```

---

## CG フォントエディタ（開発者向け）

Python 標準ライブラリのみで動作するローカル Web エディタを同梱しています。任意の参照 ROM を隣に並べた比較編集や、Page 0 ⇔ Page 1 共通文字の自動連動編集を行い、保存時に [roms/FONT.ROM](roms/FONT.ROM) と [src/gen_font.py](src/gen_font.py) を同時更新できます。

```sh
python tools/font_editor/server.py
```

Windows ではルート直下の [font_editor.bat](font_editor.bat) をダブルクリックして起動できます（詳細は [tools/font_editor/README.md](tools/font_editor/README.md)）。

---

## バージョン管理

- [VERSION](VERSION) を単一のバージョン基準として管理しています（Semantic Versioning）。
- 変更履歴は [CHANGELOG.md](CHANGELOG.md) に記録しています。

---

## リポジトリ構成

```text
README.md            このファイル
LICENSE              MIT ライセンス
VERSION              現在のフォントパッケージバージョン
CHANGELOG.md         リリース・変更履歴
build.ps1            Windows 用 FONT.ROM 生成＆テストスクリプト
font_editor.bat      Windows 用フォントエディタ起動スクリプト
roms/                生成済み FONT.ROM (4,096B)
src/                 FONT.ROM 生成ソース (gen_font.py)
tools/font_editor/   Web CG フォントエディタ（任意比較 ROM との左右比較・P0⇔P1連動対応）
```
