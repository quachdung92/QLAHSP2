-- "Án điểm" cần tra cứu/thống kê theo KỲ ĐƯỢC TÍCH (kỳ hiện hành tại thời điểm tick checkbox),
-- KHÁC "Án xét xử rút kinh nghiệm" (dùng thẳng cột "kyHoanThanh" đã có sẵn — tính vào kỳ xét xử
-- xong). Xem CLAUDE.md mục "Án điểm / Án xét xử rút kinh nghiệm" (2026-12-01).
alter table "vuan" add column if not exists "kyAnDiemId" text references "kybaocao"("id");

notify pgrst, 'reload schema';
