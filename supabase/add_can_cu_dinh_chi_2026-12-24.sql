-- Căn cứ đình chỉ trên sự kiện hoàn thành (hinhThucHoanThanh = 'dinh_chi'), để tự điền dòng lý do Biểu 2/3
alter table "lichsuChuyenGiaiDoan" add column if not exists "canCuDinhChi" text not null default '';
notify pgrst, 'reload schema';
