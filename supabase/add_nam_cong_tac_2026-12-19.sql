-- Năm công tác do người dùng chọn tay cho 1 kỳ báo cáo (null = tự nhận diện theo tên kỳ).
alter table "kybaocao" add column if not exists "namCongTac" text;
notify pgrst, 'reload schema';
