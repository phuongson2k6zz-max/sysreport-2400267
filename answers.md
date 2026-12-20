# Câu trả lời bài thực hành

## Phần 3.6: Khác nhau giữa `git revert` và `git reset --hard`
- `git revert` tạo một commit mới để đảo ngược thay đổi của commit cũ, giữ nguyên lịch sử commit phía sau nên an toàn khi làm việc trên nhánh chung hoặc đã đẩy lên remote.
- `git reset --hard` đưa con trỏ nhánh về commit trước đó và xóa bỏ cả commit lẫn thay đổi trong working directory/staging area, dễ làm mất dữ liệu hoặc lệch lịch sử nếu dùng trên nhánh đã chia sẻ.

## Phần 5.1: Giấy phép mã nguồn mở
- **(a)** Giấy phép **MIT** là giấy phép **permissive**.
- **(b)** Điểm khác biệt chính giữa **MIT** và **GPL-3.0**: MIT là giấy phép cho phép (permissive) cho phép dùng, sửa, phân phối lại kể cả trong mã nguồn đóng/thương mại chỉ cần giữ nguyên thông báo bản quyền và giấy phép gốc; GPL-3.0 là giấy phép copyleft yêu cầu bản phân phối phái sinh phải giữ nguyên giấy phép GPL-3.0 và cung cấp mã nguồn tương ứng.
- **(c)** 3 phần mềm mã nguồn mở đã dùng trong bài và giấy phép:
  1. **GNU Bash** — GPL-3.0-or-later
  2. **Git** — GPL-2.0
  3. **Linux kernel** — GPL-2.0
