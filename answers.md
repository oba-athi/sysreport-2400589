# Giải thích sự khác nhau giữa git revert và git reset --hard

- `git revert`: Tạo một commit mới đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử commit và an toàn khi làm việc nhóm hoặc đã đẩy lên remote.
- `git reset --hard`: Đưa nhánh về commit chỉ định và xóa vĩnh viễn các commit sau đó cùng toàn bộ thay đổi chưa commit trong thư mục làm việc.
---

# Câu trả lời Phần 5

## (a) Giấy phép chọn là "permissive" hay "copyleft"?
Giấy phép **MIT** là giấy phép **permissive** (nếu chọn **GPL-3.0** thì là **copyleft**).

## (b) Một điểm khác biệt chính giữa MIT và GPL-3.0
**MIT** cho phép người dùng sử dụng, sửa đổi và phân phối lại mã nguồn (kể cả trong phần mềm độc quyền/đóng mã) chỉ cần giữ nguyên thông báo bản quyền và giấy phép MIT; trong khi **GPL-3.0** là giấy phép copyleft mạnh, yêu cầu khi phân phối các bản phái sinh/sửa đổi thì phải cấp phép lại theo **GPL-3.0** và cung cấp mã nguồn tương ứng.

## (c) 3 phần mềm mã nguồn mở đã dùng trong bài và giấy phép của chúng
1. **GNU Bash**: giấy phép **GPL-3.0-or-later**
2. **Git**: giấy phép **GPL-2.0**
3. **GNU Coreutils** (cung cấp các lệnh như `ls`, `cp`, `mkdir`, `cat`, `head`, `sort`, `date` trên Linux): giấy phép **GPL-3.0-or-later**
