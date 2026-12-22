-- Điều chỉnh số liệu theo kỳ (2026-12-22): lưu các khoản bù cộng/trừ thẳng vào Biểu 2/3 của CHÍNH kỳ đó.
-- Dạng: [{"bieu":2,"ma":57,"delta":1,"lyDo":"..."}]
alter table "kybaocao" add column if not exists "dieuChinhSoLieu" jsonb not null default '[]'::jsonb;
notify pgrst, 'reload schema';
