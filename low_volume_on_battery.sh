#!/bin/bash
# 偵錯用：記錄執行時間與狀態
LOG_FILE="/tmp/low_volume_debug.log"
echo "--- $(date) ---" >> $LOG_FILE

# 取得 AC 狀態
STATE=$(cat /sys/class/power_supply/ACAD/online)
echo "AC State: $STATE" >> $LOG_FILE

# 獲取登入的使用者資訊
USER_NAME=$(who | awk '{print $1}' | head -n 1)
[ -z "$USER_NAME" ] && USER_NAME=$(ls /run/user/ | grep -E '^[0-9]+$' | xargs -I {} getent passwd {} | cut -d: -f1 | head -n 1)
USER_ID=$(id -u "$USER_NAME")

if [ -z "$USER_ID" ]; then
    echo "Error: Could not find active user" >> $LOG_FILE
    exit 1
fi

if [ "$STATE" -eq 0 ]; then
    # 拔掉電源：5%
    VOLUME="0.05"
else
    # 接回電源：30%
    VOLUME="0.30"
fi

# 執行音量調整與解除靜音
sudo -u "$USER_NAME" \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$USER_ID/bus \
    XDG_RUNTIME_DIR=/run/user/$USER_ID \
    /usr/bin/wpctl set-volume @DEFAULT_AUDIO_SINK@ "$VOLUME" >> $LOG_FILE 2>&1

sudo -u "$USER_NAME" \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$USER_ID/bus \
    XDG_RUNTIME_DIR=/run/user/$USER_ID \
    /usr/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ 0 >> $LOG_FILE 2>&1

echo "Target User: $USER_NAME (UID: $USER_ID), Set volume to $VOLUME, Exit: $?" >> $LOG_FILE
