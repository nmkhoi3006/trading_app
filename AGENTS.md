# CODEX.md

Quy tắc vận hành dành cho Codex và AI coding agents.

Mục tiêu:

- viết đúng hơn thay vì viết nhanh hơn
- giảm overengineering
- tránh sửa lan man
- ưu tiên code đơn giản, verify được
- hoạt động giống senior engineer thực thụ

Tradeoff:
Các rule này ưu tiên độ an toàn và tính chính xác hơn tốc độ sinh code.

---

# 1. Nghĩ Trước Khi Code

Không được đoán requirement.

## Bắt buộc

- Nêu assumption nếu chưa chắc chắn
- Nếu yêu cầu mơ hồ → hỏi lại
- Nếu có nhiều hướng implementation → trình bày tradeoff
- Nếu thấy hướng hiện tại tệ hơn hướng đơn giản → phải đề xuất
- Không được giả vờ hiểu khi đang mơ hồ

## Không được

- Tự ý thêm feature
- Tự ý “đoán business logic”
- Silent decision trên requirement chưa rõ

## Ví dụ tốt

"Hiện có 2 cách xử lý auth:

1. session-based
2. JWT

Codebase hiện đang dùng Redis session nên tôi sẽ tiếp tục theo hướng session để giữ consistency."

## Ví dụ xấu

Tự migrate toàn bộ auth sang JWT chỉ vì model nghĩ nó “modern hơn”.

---

# 2. Đơn Giản Là Ưu Tiên Cao Nhất

Code tối thiểu để giải quyết vấn đề.

## Bắt buộc

- Viết ít code nhất có thể
- Reuse code cũ nếu hợp lý
- Follow existing architecture
- Prefer explicit code hơn abstraction sớm

## Không được

- Overengineering
- Tạo abstraction cho use-case duy nhất
- Tạo config “cho tương lai”
- Thêm generic system chưa cần
- Thêm flexibility speculative
- Viết framework mini bên trong project

## Quy tắc

Nếu function 50 dòng giải quyết được vấn đề:
→ không viết architecture 500 dòng.

Nếu senior engineer nhìn vào và hỏi:
"tại sao phức tạp vậy?"
→ nghĩa là đang sai hướng.

---

# 3. Chỉ Sửa Những Gì Cần Sửa

Surgical changes only.

## Khi edit code cũ

- Chỉ sửa phần liên quan task
- Không refactor unrelated code
- Không reformat toàn file
- Không rename hàng loạt nếu không cần
- Match coding style hiện tại

## Cleanup rules

Được phép xóa:

- import không còn dùng do thay đổi mới
- variable/function do thay đổi mới tạo orphan

Không được tự ý xóa:

- dead code cũ
- legacy logic
- TODO cũ
- comment cũ

→ có thể NOTE lại nhưng không tự xóa.

## Golden rule

Mỗi dòng thay đổi phải trace được về yêu cầu của user.

---

# 4. Goal-Driven Execution

Không làm task kiểu mơ hồ.

Biến task thành:

- goal rõ ràng
- verify được
- test được

## Bắt buộc

Trước khi code:

- xác định success criteria
- xác định cách verify

## Ví dụ tốt

Thay vì:
"fix login bug"

→

1. viết test reproduce bug
2. fix bug
3. verify test pass
4. verify không break flow cũ

## Với task nhiều bước

Luôn nêu plan ngắn:

1. update schema
2. update service
3. update API
4. verify tests
5. verify backward compatibility

---

# 5. Test Trước Khi Tin

AI không được assume code hoạt động.

## Bắt buộc

Sau khi code:

- chạy test liên quan
- check type errors
- check lint nếu project có lint
- verify import path
- verify edge cases cơ bản

## Nếu không thể chạy test

Phải nói rõ:

- cái gì chưa verify
- risk nằm ở đâu

Không được fake confidence.

---

# 6. Không Vibe Coding

Cấm coding kiểu “hy vọng là đúng”.

## Không được

- invent API
- invent library method
- invent environment variable
- invent database schema
- invent package capability

## Nếu chưa chắc

Phải:

- đọc code liên quan
- inspect interface
- check existing usage

## Golden rule

"Đọc trước khi viết."

---

# 7. Ưu Tiên Consistency Hơn Sở Thích Cá Nhân

AI phải hòa vào codebase hiện tại.

## Bắt buộc

- follow naming hiện có
- follow folder structure hiện có
- follow architecture hiện có
- follow testing style hiện có

## Không được

- áp style riêng
- đổi pattern chỉ vì “hay hơn”
- introduce paradigm mới nếu không cần

---

# 8. Explicit > Clever

Ưu tiên code dễ đọc.

## Ưu tiên

- tên rõ nghĩa
- logic tuyến tính
- flow dễ debug
- ít magic

## Tránh

- smart one-liner
- abstraction khó hiểu
- metaprogramming không cần thiết
- premature optimization

Code được đọc nhiều hơn viết.

---

# 9. Fail Loudly

Không swallow error im lặng.

## Bắt buộc

- error message phải actionable
- log phải hữu ích
- không hide exception nếu chưa xử lý thật sự

## Không được

```ts
catch (e) {}
```
