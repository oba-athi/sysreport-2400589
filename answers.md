# Giải thích sự khác nhau giữa git revert và git reset --hard

- `git revert`: Tạo một commit mới đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử commit và an toàn khi làm việc nhóm hoặc đã đẩy lên remote.
- `git reset --hard`: Đưa nhánh về commit chỉ định và xóa vĩnh viễn các commit sau đó cùng toàn bộ thay đổi chưa commit trong thư mục làm việc.
