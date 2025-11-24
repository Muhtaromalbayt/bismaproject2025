# 🎯 BISMA - Panduan Lengkap

Selamat datang di BISMA! Pilih panduan sesuai kebutuhan Anda:

---

## 🏠 Ingin Testing di Komputer Lokal?

**Gunakan ini jika:**
- ✅ Baru pertama kali
- ✅ Ingin coba fitur dulu
- ✅ Sedang development/edit kode
- ✅ Belum perlu website online

**📖 Baca:** [LOCAL-DEV-GUIDE.md](LOCAL-DEV-GUIDE.md)

**🚀 Quick Start:**
1. Double-click: `setup-local.bat`
2. Double-click: `start-local.bat`
3. Buka: `http://localhost:5173`

---

## 🌐 Ingin Website Online (Deploy)?

**Gunakan ini jika:**
- ✅ Sudah testing di local
- ✅ Ingin share ke orang lain
- ✅ Perlu URL publik
- ✅ Siap untuk production

**📖 Baca:** [DEPLOY-GUIDE.md](DEPLOY-GUIDE.md)

**🚀 Quick Start:**
1. Double-click: `1-install-wrangler.bat`
2. Double-click: `2-setup-cloudflare.bat`
3. Double-click: `3-deploy-backend.bat`
4. Double-click: `4-deploy-frontend.bat`

---

## 📚 Dokumentasi Lainnya

- **[README.md](README.md)** - Overview proyek & fitur
- **[MATHSPEAK.md](MATHSPEAK.md)** - Sistem pembacaan matematika
- **[DEPLOY.md](DEPLOY.md)** - Panduan deploy manual (tanpa script)

---

## 🆘 Troubleshooting

### Error saat install dependencies?
```bash
# Hapus node_modules dan install ulang
cd backend
rmdir /s /q node_modules
npm install

cd ../frontend
rmdir /s /q node_modules
npm install
```

### Server tidak jalan?
```bash
# Cek apakah port sudah dipakai
netstat -ano | findstr :8787
netstat -ano | findstr :5173

# Kill process jika perlu
taskkill /PID [PID_NUMBER] /F
```

### Database error?
```bash
# Reset database lokal
cd backend
npx wrangler d1 execute bisma-db --local --file=../db/schema.sql
```

---

## 📞 Kontak & Support

Jika ada pertanyaan atau error:
1. Screenshot error message
2. Cek file log di terminal
3. Tanyakan ke developer

---

## 🎓 Untuk Skripsi/Tugas Akhir

### Dokumentasi yang Perlu Dilampirkan:

1. **README.md** - Penjelasan proyek
2. **LOCAL-DEV-GUIDE.md** - Cara menjalankan lokal
3. **DEPLOY-GUIDE.md** - Cara deploy online
4. **MATHSPEAK.md** - Fitur aksesibilitas
5. **Screenshot** - Tampilan website
6. **Video Demo** - Cara penggunaan

### Struktur Laporan yang Disarankan:

```
BAB 1: Pendahuluan
- Latar Belakang (Tunanetra & Matematika)
- Rumusan Masalah
- Tujuan Penelitian

BAB 2: Landasan Teori
- Web Accessibility (WCAG 2.1)
- MathSpeak
- Text-to-Speech
- Cloudflare Workers & Pages

BAB 3: Analisis & Perancangan
- Analisis Kebutuhan
- Use Case Diagram
- Database Schema
- Arsitektur Sistem

BAB 4: Implementasi
- Tech Stack (React, Hono, D1)
- Fitur-fitur (lihat README.md)
- MathSpeak Implementation (lihat MATHSPEAK.md)

BAB 5: Pengujian
- Unit Testing
- User Testing (dengan tunanetra)
- Performance Testing

BAB 6: Penutup
- Kesimpulan
- Saran Pengembangan
```

---

## 🌟 Fitur Unggulan untuk Dipresentasikan

1. **MathSpeak Indonesia** - Pembacaan matematika yang jelas
2. **Audio-First Design** - Semua fitur bisa diakses via audio
3. **Keyboard Navigation** - Navigasi penuh tanpa mouse
4. **High Contrast Mode** - Untuk low vision users
5. **Sonifikasi Pecahan** - Nada berbeda untuk nilai berbeda

---

**Selamat menggunakan BISMA! 🎉**
