/* ==========================================================================
   PENGATURAN APLIKASI CBT  (buka dengan Notepad, ubah tulisan di antara tanda kutip, simpan)
   --------------------------------------------------------------------------
   Aturan: JANGAN menghapus tanda kutip ' ' dan titik koma ; di akhir baris.
   Baris yang diawali // hanyalah catatan, tidak berpengaruh.
   ========================================================================== */

// 1) ALAMAT SERVER (WAJIB DIISI)
//    Alamat function "api" di Supabase. Bentuknya:
//    https://KODE-PROYEK-ANDA.supabase.co/functions/v1/api
window.CBT_API_URL = 'https://pjcmymiesocmggjcdhto.supabase.co/functions/v1/api';

// 2) TAUTAN APLIKASI UNTUK KODE QR (BOLEH DIKOSONGKAN)
//    Alamat web aplikasi ini (alamat yang dibuka murid), dipakai pada QR di Kartu Peserta.
//    Jika kosong, otomatis memakai alamat halaman yang sedang dibuka.
//    Contoh: 'https://namaanda.github.io/cbt-sekolah/'
window.CBT_TAUTAN_APLIKASI = '';
