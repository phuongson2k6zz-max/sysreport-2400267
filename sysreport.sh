#!/bin/bash
# Tác giả: Tâm
# MSSV: 2400267
# Mô tả: Thu thập thông tin hệ thống, tài nguyên, tiến trình và người dùng UID >= 1000.

if [ -z "$1" ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

collect_system_info() {
    {
        echo "=========================================="
        echo "BÁO CÁO HỆ THỐNG"
        echo "=========================================="
        echo "Thời điểm tạo báo cáo: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Tên máy (hostname): $(hostname)"
        echo "Phiên bản kernel: $(uname -r)"
        echo ""
        echo "--- Dung lượng RAM (free -h) ---"
        free -h
        echo ""
        echo "--- Dung lượng ổ đĩa phân vùng / (df -h /) ---"
        df -h /
        echo ""
        echo "--- Số tiến trình đang chạy ---"
        ps -e --no-headers | wc -l
        echo ""
        echo "--- Top 5 tiến trình chiếm nhiều bộ nhớ nhất ---"
        ps aux --sort=-%mem | head -n 6
        echo ""
        echo "--- Danh sách người dùng có UID >= 1000 ---"
        awk -F: '$3 >= 1000 {print $1 " (UID=" $3 ", Home=" $6 ")"}' /etc/passwd
    } > "$OUTPUT_FILE"
}

collect_system_info

for metric in "uptime" "loadavg"; do
    {
        echo ""
        echo "--- Thông tin $metric ---"
        if [ "$metric" = "uptime" ]; then
            uptime -p 2>/dev/null || uptime
        else
            cat /proc/loadavg
        fi
    } >> "$OUTPUT_FILE"
done

USED_PCT=$(df -P / | awk 'NR==2 {gsub("%", "", $5); print $5}')

if [ "$USED_PCT" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${USED_PCT}%)"
else
    echo "Ổ đĩa ổn định (${USED_PCT}%)"
fi

collect_network_info() {
    {
        echo ""
        echo "--- Địa chỉ IP các card mạng (ip -br addr) ---"
        ip -br addr
        echo ""
        echo "--- Các cổng đang lắng nghe (ss -tuln) ---"
        ss -tuln
    } >> "$OUTPUT_FILE"
}

collect_network_info
