-- Lịch sử chỉnh sửa "bản rút gọn" (2026-11-29): mỗi lần Dũng nhập lại bản rút gọn đã chỉnh sửa/bổ
-- sung ghi chú (sau khi tải lên claude.ai sửa), hệ thống ghi nhớ cả bản hệ thống tự tính LÚC NHẬP
-- LẠI lẫn bản đã chỉnh sửa (giá trị khác + ghi chú tay) vào mảng này — KHÔNG đổi số liệu báo cáo
-- (log vẫn là nguồn sự thật duy nhất), chỉ để đối chiếu/ghi nhớ. Xem nhapBanRutGonDaSua trong
-- qlahs-sup.html. Mỗi phần tử: {thoiDiem, nguoiThucHien, thayDoi:[{sheet,dong,cot,truoc,sau}], ghiChu:[...]}
alter table "kybaocao" add column if not exists "lichSuChinhSuaRutGon" jsonb not null default '[]';
notify pgrst, 'reload schema';
