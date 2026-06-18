---
name:          "README.md"
description:   "電源狀態自動音量控制專案說明"
created_date:  "2026/06/18 10:00:00"
modified_date: "2026/06/18 10:00:00"
project_version: "1.0.0"
document_version: "1.0.0"
agent_sign: ['mimas9107', 'gemini cli/gemini-2.0-flash-thinking-exp']
---
# 電源狀態自動音量控制 (Low Volume on Battery)


此專案旨在解決在圖書館等安靜場所使用 Debian 13 (GNOME/PipeWire) 筆電時，避免拔除電源後音量過大造成的困擾。

## 功能描述
- **拔除電源 (Battery)**：自動將音量調至 **5%** 並解除靜音。
- **連接電源 (AC)**：自動恢復音量至 **30%** 並解除靜音。

## 檔案說明
- `low_volume_on_battery.sh`: 音量控制主腳本，負責偵測電源狀態並透過 `wpctl` 調整音量。
- `99-low-volume-battery.rules`: udev 規則檔，監控硬體電源變化並觸發腳本。

## 安裝步驟

1. **放置腳本並賦予執行權限**
   ```bash
   sudo cp low_volume_on_battery.sh /usr/local/bin/
   sudo chmod +x /usr/local/bin/low_volume_on_battery.sh
   ```

2. **放置 udev 規則**
   ```bash
   sudo cp 99-low-volume-battery.rules /etc/udev/rules.d/
   ```

3. **使其生效**
   ```bash
   sudo udevadm control --reload-rules
   ```

## 測試與驗證

- **手動觸發測試**：
  在拔除或連接電源的狀態下執行：
  ```bash
  sudo udevadm trigger --subsystem-match=power_supply
  ```

- **查看運作日誌**：
  若功能未運作，請檢查除錯日誌：
  ```bash
  cat /tmp/low_volume_debug.log
  ```
  或是查看系統 udev 服務狀態：
  ```bash
  journalctl -u systemd-udevd -f
  ```

## 注意事項
- 本腳本針對 Debian 13 預設的 **PipeWire (wpctl)** 進行開發。
- 腳本會自動偵測目前登入的使用者 UID (1000+) 以獲取正確的 D-Bus Session 權限。
