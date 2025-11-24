# BISMA (Bahasa Instruksi Simbol Matematika Audio)

**Aplikasi Pembelajaran Pecahan Ramah Tunanetra (Prototype Skripsi)**

BISMA adalah aplikasi web fullstack yang dirancang untuk membantu siswa tunanetra belajar konsep pecahan matematika melalui pendekatan audio-first dan antarmuka yang aksesibel.

![Learning Page Mockup](artifacts/learning_page_mockup.png)

## Fitur Utama

*   **Aksesibilitas Penuh**: Dukungan screen reader (ARIA), navigasi keyboard, dan mode kontras tinggi.
*   **Audio-First Learning**: Setiap materi dan soal dilengkapi dengan panduan suara (Text-to-Speech) dan umpan balik audio.
*   **MathSpeak Indonesia**: Sistem pembacaan simbol matematika yang jelas dan tidak ambigu, mengikuti standar MathSpeak internasional (lihat [MATHSPEAK.md](MATHSPEAK.md)).
*   **Visualisasi Sonifikasi**: Representasi nilai pecahan menggunakan frekuensi nada (semakin besar nilai, semakin tinggi nada).
*   **Latihan Interaktif**: Soal pilihan ganda, isian, dan audio dengan penilaian otomatis.
*   **Manajemen Konten**: Admin dashboard untuk mengelola bank soal.

## Teknologi

*   **Frontend**: React (Vite) + TailwindCSS (Soft/Educational Theme)
*   **Backend**: Cloudflare Workers (Hono Framework)
*   **Database**: Cloudflare D1 (SQLite)
*   **Hosting**: Cloudflare Pages

## Struktur Project

```
/
├── frontend/       # Aplikasi React (UI/UX)
│   ├── src/
│   │   ├── components/ # Komponen UI (Navbar, Pagination, dll)
│   │   ├── pages/      # Halaman (Belajar, Latihan, Admin)
│   │   └── contexts/   # State Global (Aksesibilitas)
│   └── ...
├── backend/        # API Server (Cloudflare Workers)
│   ├── src/
│   │   └── index.ts    # Entry point API
│   └── ...
└── db/             # Database
    └── schema.sql  # Skema tabel D1
```

## Cara Menjalankan (Lokal)

### Prasyarat
*   Node.js (v18+)
*   Wrangler CLI (`npm install -g wrangler`)

### 1. Setup Backend & Database

Masuk ke folder backend:
```bash
cd backend
npm install
```

Inisialisasi database lokal:
```bash
npx wrangler d1 execute bisma-db --local --file=../db/schema.sql
```

Jalankan server backend:
```bash
npm run dev
```
Server akan berjalan di `http://localhost:8787`.

### 2. Setup Frontend

Buka terminal baru dan masuk ke folder frontend:
```bash
cd frontend
npm install
```

Jalankan server frontend:
```bash
npm run dev
```
Buka browser di `http://localhost:5173`. Frontend akan otomatis terhubung ke backend lokal via proxy.

## Cara Deploy ke Cloudflare

### 1. Deploy Database (D1)
```bash
npx wrangler d1 create bisma-db
```
Salin `database_id` ke `backend/wrangler.toml`.

Terapkan skema ke database remote:
```bash
npx wrangler d1 execute bisma-db --remote --file=../db/schema.sql
```

### 2. Deploy Backend (Workers)
```bash
cd backend
npm run deploy
```
Catat URL worker yang muncul (misal: `https://bisma-backend.username.workers.dev`).

### 3. Deploy Frontend (Pages)
Update `frontend/vite.config.ts` atau konfigurasi environment variable di Cloudflare Pages agar mengarah ke URL backend produksi.

Build dan deploy:
```bash
cd frontend
npm run build
npx wrangler pages deploy dist --project-name bisma-frontend
```

## Alur Belajar

1.  **Konsep Dasar**: Pengenalan pembilang dan penyebut.
2.  **Representasi Audio**: Memahami nilai pecahan melalui nada.
3.  **Operasi**: Latihan penjumlahan, pengurangan, perkalian, pembagian.
4.  **Visualisasi**: Mendengar urutan pecahan.
5.  **Latihan**: Menguji pemahaman dengan soal interaktif.

## Kontak Pengembang
[Nama Mahasiswa]
[Nama Kampus]
