#!/bin/bash
# Tac gia: Pham Thi Thai Bao
# MSSV: 2400589
# Mo ta: Thu thap thong tin he thong Linux va xuat bao cao ra tep

if [ "$#" -lt 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

collect_report() {
    {
        echo "=== BAO CAO HE THONG LINUX ==="
        echo "Thoi diem tao bao cao: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Ten may (Hostname): $(hostname)"
        echo "Phien ban kernel: $(uname -r)"
        echo ""
        echo "--- Dung luong RAM (free -h) ---"
        free -h
        echo ""
        echo "--- Dung luong o dia phan vung / (df -h /) ---"
        df -h /
        echo ""
        echo "So tien trinh dang chay: $(ps -e --no-headers | wc -l)"
        echo ""
        echo "--- Top 5 tien trinh chiem nhieu bo nho nhat ---"
        ps aux --sort=-%mem | head -n 6
        echo ""
        echo "--- Danh sach nguoi dung co UID >= 1000 ---"
        awk -F: '$3 >= 1000 {print $1 " (UID=" $3 ", Home=" $6 ")"}' /etc/passwd
    } > "$OUTPUT_FILE"
}

check_disk_usage() {
    local usage_pct
    usage_pct=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

    for pct in "$usage_pct"; do
        if [ "$pct" -gt 80 ]; then
            echo "CẢNH BÁO: Ổ đĩa sắp đầy (${pct}%)"
        else
            echo "Ổ đĩa ổn định (${pct}%)"
        fi
    done
}

collect_report
check_disk_usage
