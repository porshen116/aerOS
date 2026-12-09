#!/bin/bash
MARKER_FILE="$HOME/.config/aeros-benchmark-done"
if [ -f "$MARKER_FILE" ]; then exit 0; fi
TOTAL_SCORE=0
CPU_CORES=$(lscpu | grep "^CPU(s):" | awk '{print $2}')
CPU_THREADS=$(lscpu | grep "^Thread(s) per core:" | awk '{print $4}')
RAM_GB=$(free -g | awk '/^Mem:/{print $2}')
if [ "$RAM_GB" -eq 0 ]; then RAM_GB=1; fi
TOTAL_SCORE=$((TOTAL_SCORE + (CPU_CORES * 10) + (CPU_THREADS * 5) + (RAM_GB * 8)))
DISK_NAME=$(lsblk -d -n -o NAME | head -n1)
IS_ROTATIONAL=$(cat /sys/block/$DISK_NAME/queue/rotational 2>/dev/null)
if [ "$IS_ROTATIONAL" = "0" ]; then TOTAL_SCORE=$((TOTAL_SCORE + 30)); else TOTAL_SCORE=$((TOTAL_SCORE + 10)); fi
RAM_TYPE=$(inxi -m 2>/dev/null | grep -oE "DDR[1-5]" | head -n1)
MIN_VRAM=$(inxi -G -c0 2>/dev/null | grep -oE "size: [0-9]+[M|G]B" | awk '{print $2}' | sed 's/MB//g' | sort -n | head -n1)
case "$RAM_TYPE" in
    "DDR4"|"DDR5") TOTAL_SCORE=$((TOTAL_SCORE + 20)) ;;
    "DDR3")        TOTAL_SCORE=$((TOTAL_SCORE + 10)) ;;
    *)             TOTAL_SCORE=$((TOTAL_SCORE + 5))  ;;
esac
if [ -n "$MIN_VRAM" ] && [ "$MIN_VRAM" -gt 512 ] 2>/dev/null; then TOTAL_SCORE=$((TOTAL_SCORE + 20)); fi
if [ "$TOTAL_SCORE" -lt 80 ]; then
    xfconf-query -c xfwm4 -p /general/use_compositing -s false
else
    xfconf-query -c xfwm4 -p /general/use_compositing -s true
fi
touch "$MARKER_FILE"
