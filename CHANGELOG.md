# Changelog

本プロジェクトは [Semantic Versioning](https://semver.org/) に準拠してバージョン管理します。

## [Unreleased]

## [0.1.0] - 2026-12-05

### Added
- `mz1500-open-monitor` から CG フォント ROM 関連資産（`src/gen_font.py`, `roms/FONT.ROM`, `tools/font_editor/`, `font_editor.bat`）を独立リポジトリとして分離
- `VERSION` / `CHANGELOG.md` / `build.ps1`（生成＋4,096B・同期テスト検証）を整備
- Page 0（CG-I）および Page 1（CG-II）計 512 スロット分のクリーンルーム 8×8 フォント ROM（`roms/FONT.ROM`, 4,096B）を収録
- ローカル Web フォントエディタ（比較 ROM 並置表示・矩形選択・P0⇔P1 自動連動・`src/gen_font.py` 自動同期）を収録
