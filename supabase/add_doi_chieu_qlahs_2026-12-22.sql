-- Lưu kết quả rà soát đối chiếu QLAHS (Cài đặt → Đối chiếu QLAHS) — dùng chung cho mọi cán bộ.
-- Mỗi dòng = 1 mục lệch đã được cán bộ rà soát:
--   "chuKy"   = chữ ký nội dung chênh lệch tại thời điểm rà soát; file sau mà chênh lệch GIỐNG HỆT thì tự ẩn,
--               đổi khác thì hiện lại.
--   "vinhVien"= true khi bấm "Không cảnh báo lại" (ẩn bất kể thay đổi — dùng cho mục nghiêm trọng).
-- Chạy 1 lần trong Supabase Dashboard → SQL Editor.
create table if not exists "doiChieuQlahs" (
  "id"        text primary key,            -- "<nhóm>|<mã QLAHS hoặc mã PM>"
  "nhom"      text not null,
  "chuKy"     text not null default '',
  "vinhVien"  boolean not null default false,
  "tenFile"   text,
  "nguoi"     text,
  "ngay"      timestamptz not null default now()
);
alter table "doiChieuQlahs" enable row level security;
create policy "authenticated_read_write" on "doiChieuQlahs" for all
  using (auth.role() = 'authenticated') with check (auth.role() = 'authenticated');
notify pgrst, 'reload schema';
