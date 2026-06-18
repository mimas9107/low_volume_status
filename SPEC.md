---
name:          "SPEC.md"
description:   "專案技術規格書"
created_date:  "2026/06/18 10:00:00"
modified_date: "2026/06/18 10:00:00"
project_version: "1.0.0"
document_version: "1.0.0"
agent_sign: ['mimas9107', 'gemini cli/gemini-2.0-flash-thinking-exp']
---
# 技術規格書 (SPEC)

## 目標
在 Debian 13 (GNOME/PipeWire) 環境下，根據電源狀態（AC/Battery）自動調整音量。

## 系統需求
- Debian 13 或相容系統
- PipeWire (wpctl)
- udev

## 設計細節
- 透過 udev 監控 `power_supply` 子系統。
- 腳本需在正確的使用者 Session 下執行 `wpctl`。
