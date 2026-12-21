-- ARK CBT Asesmen: skema database Supabase (dibuat otomatis oleh build.py).
-- Tempel SELURUH isi berkas ini di Supabase > SQL Editor > Run. Aman dijalankan ulang.

create table if not exists public.master_soal (
  rn integer not null,
  "ID_Soal" text,
  "Nomor_Soal" text,
  "Jenis_Soal" text,
  "Teks_Stimulus" text,
  "Gambar_Stimulus_URL" text,
  "Teks_Soal" text,
  "Gambar_Soal_URL" text,
  "Pilihan_A" text,
  "Pilihan_B" text,
  "Pilihan_C" text,
  "Pilihan_D" text,
  "Pilihan_Benar" text,
  "Pilihan_Salah" text,
  "Kunci_Jawaban" text,
  "Pembahasan" text,
  "Bobot" text,
  "Mata_Pelajaran" text,
  "Kelas" text,
  "Jenis_Ujian" text,
  "Materi" text,
  "Pilihan_E" text,
  "Level_Kognitif" text
);
create index if not exists master_soal_rn on public.master_soal (rn);
alter table public.master_soal enable row level security;
revoke all on public.master_soal from anon, authenticated;

create table if not exists public.master_murid (
  rn integer not null,
  "Nama_Murid" text,
  "Kelas" text,
  "Token_Akses" text
);
create index if not exists master_murid_rn on public.master_murid (rn);
alter table public.master_murid enable row level security;
revoke all on public.master_murid from anon, authenticated;

create table if not exists public.hasil_ujian (
  rn integer not null,
  "Timestamp" text,
  "Nama_Murid" text,
  "Kelas" text,
  "Nilai_Akhir" text,
  "Total_Benar" text,
  "Total_Salah" text,
  "Soal_Salah_Nomor" text,
  "Pelanggaran_Tab" text,
  "Detail_Jawaban_JSON" text,
  "Mata_Pelajaran" text,
  "Ujian_Key" text,
  "Materi" text,
  "Judul_Ujian" text
);
create index if not exists hasil_ujian_rn on public.hasil_ujian (rn);
alter table public.hasil_ujian enable row level security;
revoke all on public.hasil_ujian from anon, authenticated;

create table if not exists public.pengaturan (
  rn integer not null,
  "Kunci" text,
  "Nilai" text
);
create index if not exists pengaturan_rn on public.pengaturan (rn);
alter table public.pengaturan enable row level security;
revoke all on public.pengaturan from anon, authenticated;

create table if not exists public.data_guru (
  rn integer not null,
  "ID_Guru" text,
  "Nama_Guru" text,
  "Mata_Pelajaran" text,
  "Kelas" text,
  "Password_Hash" text,
  "Username" text
);
create index if not exists data_guru_rn on public.data_guru (rn);
alter table public.data_guru enable row level security;
revoke all on public.data_guru from anon, authenticated;

create table if not exists public.bank_soal_tersimpan (
  rn integer not null,
  "ID_Arsip" text,
  "Waktu_Arsip" text,
  "Keterangan" text,
  "ID_Soal" text,
  "Nomor_Soal" text,
  "Jenis_Soal" text,
  "Teks_Stimulus" text,
  "Gambar_Stimulus_URL" text,
  "Teks_Soal" text,
  "Gambar_Soal_URL" text,
  "Pilihan_A" text,
  "Pilihan_B" text,
  "Pilihan_C" text,
  "Pilihan_D" text,
  "Pilihan_Benar" text,
  "Pilihan_Salah" text,
  "Kunci_Jawaban" text,
  "Pembahasan" text,
  "Bobot" text,
  "Mata_Pelajaran" text,
  "Kelas" text,
  "Jenis_Ujian" text,
  "Materi" text,
  "Pilihan_E" text,
  "Level_Kognitif" text
);
create index if not exists bank_soal_tersimpan_rn on public.bank_soal_tersimpan (rn);
alter table public.bank_soal_tersimpan enable row level security;
revoke all on public.bank_soal_tersimpan from anon, authenticated;

create table if not exists public.jadwal_ujian (
  rn integer not null,
  "Mata_Pelajaran" text,
  "Kelas" text,
  "Fase" text,
  "Judul_Ujian" text,
  "Durasi_Menit" text,
  "Batasi_Jadwal" text,
  "Waktu_Mulai" text,
  "Waktu_Selesai" text,
  "Tampilkan_Nilai" text,
  "Tampilkan_Pembahasan" text,
  "Acak_Soal" text,
  "Acak_Jawaban" text,
  "Batas_Pelanggaran" text,
  "Aktif" text,
  "Materi" text,
  "Jenis_Ujian" text,
  "Nilai_Minimum" text,
  "Bentuk_Ujian" text,
  "Pin_Setiap" text,
  "PIN_Proktor" text,
  "Kamera" text,
  "Proteksi" text,
  "Token_Mulai" text
);
create index if not exists jadwal_ujian_rn on public.jadwal_ujian (rn);
alter table public.jadwal_ujian enable row level security;
revoke all on public.jadwal_ujian from anon, authenticated;

create index if not exists master_soal_mapel on public.master_soal ((regexp_replace(lower("Mata_Pelajaran"), '\s', '', 'g')));
create table if not exists public.arsip_hasil (arsip text not null, rn integer not null, "Timestamp" text, "Nama_Murid" text, "Kelas" text, "Nilai_Akhir" text, "Total_Benar" text, "Total_Salah" text, "Soal_Salah_Nomor" text, "Pelanggaran_Tab" text, "Detail_Jawaban_JSON" text, "Mata_Pelajaran" text, "Ujian_Key" text, "Materi" text, "Judul_Ujian" text);
create index if not exists arsip_hasil_arsip on public.arsip_hasil (arsip);
alter table public.arsip_hasil enable row level security;
revoke all on public.arsip_hasil from anon, authenticated;

create table if not exists public.kv_props (key text primary key, value text);
create table if not exists public.kv_cache (key text primary key, value text, expires_at timestamptz not null);
create index if not exists kv_cache_exp on public.kv_cache (expires_at);
alter table public.kv_props enable row level security;
revoke all on public.kv_props from anon, authenticated;
alter table public.kv_cache enable row level security;
revoke all on public.kv_cache from anon, authenticated;

-- Tempat gambar soal (publik agar murid bisa melihat gambar).
insert into storage.buckets (id, name, public) values ('gambar', 'gambar', true) on conflict (id) do nothing;
