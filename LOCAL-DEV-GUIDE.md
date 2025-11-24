# 🏠 Panduan Menjalankan BISMA di Local (Offline)

## Kenapa Local Development?

✅ **Lebih Cepat** - Tidak perlu upload ke internet  
✅ **Gratis** - Tidak perlu akun Cloudflare dulu  
✅ **Testing** - Coba fitur sebelum deploy online  
✅ **Development** - Edit kode dan lihat hasilnya langsung  

---

## 🚀 Quick Start (2 Langkah Saja!)

### **Langkah 1: Setup (Hanya Sekali)**

Double-click file:
```
setup-local.bat
```

Script ini akan:
- ✅ Install semua dependencies (backend & frontend)
- ✅ Membuat database lokal
- ✅ Inisialisasi tabel database

**Waktu:** ~2-5 menit (tergantung koneksi internet)

---

### **Langkah 2: Jalankan Server**

Double-click file:
```
start-local.bat
```

Script ini akan:
- ✅ Membuka 2 terminal window
- ✅ Menjalankan Backend di `http://localhost:8787`
- ✅ Menjalankan Frontend di `http://localhost:5173`

**Otomatis membuka browser ke website Anda!**

---

## 🌐 Akses Website

Setelah server berjalan, buka browser dan kunjungi:

```
http://localhost:5173
```

**Website BISMA akan muncul!** 🎉

---

## 🛑 Cara Menghentikan Server

Ada 2 cara:

### **Cara 1: Tutup Terminal**
- Tutup kedua window terminal yang terbuka
- Backend dan Frontend akan otomatis berhenti

### **Cara 2: Tekan Ctrl+C**
- Di masing-masing terminal window
- Tekan `Ctrl + C`
- Ketik `Y` dan Enter

---

## 📁 Struktur Development

```
Backend Server:
- URL: http://localhost:8787
- API: http://localhost:8787/api/...
- Database: .wrangler/state/v3/d1/miniflare-D1DatabaseObject/...

Frontend Server:
- URL: http://localhost:5173
- Auto-reload saat edit kode
- Proxy ke backend otomatis
```

---

## ✏️ Edit dan Lihat Perubahan

### **Edit Frontend:**
1. Buka file di `frontend/src/...`
2. Edit kode (misal: ubah teks, warna, dll)
3. **Save** file
4. Browser akan **auto-reload** - perubahan langsung terlihat!

### **Edit Backend:**
1. Buka file di `backend/src/...`
2. Edit kode (misal: ubah API logic)
3. **Save** file
4. Wrangler akan **auto-reload** - API langsung update!

---

## 🗄️ Database Lokal

Database lokal tersimpan di:
```
backend/.wrangler/state/v3/d1/
```

### **Melihat Data di Database:**

Buka terminal di folder `backend`, lalu:

```bash
# Lihat semua soal
npx wrangler d1 execute bisma-db --local --command="SELECT * FROM soal"

# Lihat semua user
npx wrangler d1 execute bisma-db --local --command="SELECT * FROM users"

# Tambah data manual
npx wrangler d1 execute bisma-db --local --command="INSERT INTO soal (kategori_id, tipe, pertanyaan, jawaban_benar) VALUES (1, 'multiple_choice', 'Test?', 'A')"
```

### **Reset Database (Hapus Semua Data):**

```bash
cd backend
npx wrangler d1 execute bisma-db --local --file=../db/schema.sql
```

---

## 🧪 Testing Fitur

### **1. Test Admin Dashboard**

1. Buka: `http://localhost:5173/admin`
2. Tambah soal baru
3. Lihat daftar soal

### **2. Test Learning Modules**

1. Buka: `http://localhost:5173/learn/basic`
2. Klik tombol speaker 🔊
3. Dengarkan audio matematika
4. Navigasi ke modul lain

### **3. Test Practice**

1. Buka: `http://localhost:5173/practice`
2. Jawab soal
3. Lihat skor

---

## 🔧 Troubleshooting

### **Error: "Port 8787 already in use"**

**Solusi:**
1. Ada backend server yang masih jalan
2. Tutup semua terminal
3. Atau ganti port di `backend/wrangler.toml`:
   ```toml
   [dev]
   port = 8788
   ```

### **Error: "Port 5173 already in use"**

**Solusi:**
1. Ada frontend server yang masih jalan
2. Tutup terminal frontend
3. Atau Vite akan otomatis pakai port lain (5174, 5175, dll)

### **Error: "Cannot find module"**

**Solusi:**
1. Jalankan ulang `setup-local.bat`
2. Atau manual:
   ```bash
   cd backend
   npm install
   cd ../frontend
   npm install
   ```

### **Database kosong / tidak ada data**

**Solusi:**
```bash
cd backend
npx wrangler d1 execute bisma-db --local --file=../db/schema.sql
```

### **Frontend tidak bisa connect ke Backend**

**Solusi:**
1. Pastikan backend server jalan di `http://localhost:8787`
2. Cek `frontend/vite.config.ts` - proxy harus mengarah ke port 8787
3. Restart kedua server

---

## 📊 Development Workflow

```
1. Edit kode di VS Code / editor favorit
   ↓
2. Save file
   ↓
3. Browser auto-reload (frontend)
   atau
   Wrangler auto-reload (backend)
   ↓
4. Test perubahan di browser
   ↓
5. Ulangi!
```

---

## 🎯 Checklist Local Development

- [ ] Install dependencies (`setup-local.bat`)
- [ ] Start servers (`start-local.bat`)
- [ ] Buka `http://localhost:5173`
- [ ] Test semua fitur
- [ ] Edit kode dan lihat perubahan
- [ ] ✅ Siap untuk deploy online!

---

## 🌐 Siap Deploy Online?

Setelah testing di local dan semua OK, deploy ke Cloudflare:

1. Jalankan: `1-install-wrangler.bat`
2. Jalankan: `2-setup-cloudflare.bat`
3. Jalankan: `3-deploy-backend.bat`
4. Jalankan: `4-deploy-frontend.bat`
5. **Website online!** 🎉

Lihat `DEPLOY-GUIDE.md` untuk detail.

---

## 💡 Tips

### **Shortcut Keyboard**

- `Ctrl + C` - Stop server
- `Ctrl + Shift + R` - Hard reload browser (clear cache)
- `F12` - Buka DevTools untuk debugging

### **Recommended Extensions (VS Code)**

- ESLint - Linting JavaScript/TypeScript
- Prettier - Code formatting
- Tailwind CSS IntelliSense - Autocomplete Tailwind classes

### **Hot Reload**

Kedua server (frontend & backend) support **hot reload**:
- Edit file → Save → Langsung terlihat di browser!
- Tidak perlu restart server

---

## 📞 Butuh Bantuan?

Jika ada error:
1. Screenshot error message
2. Cek terminal untuk detail error
3. Tanyakan ke saya!

**Selamat coding! 🚀**
