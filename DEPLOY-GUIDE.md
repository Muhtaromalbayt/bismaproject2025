# 🚀 Panduan Deployment BISMA - Menggunakan Script Batch

## Cara Tercepat Deploy ke Cloudflare

Saya sudah membuatkan script batch yang akan mempermudah proses deployment. Ikuti langkah-langkah berikut:

---

## 📋 Langkah-langkah Deployment

### **Langkah 1: Install Wrangler CLI**

Double-click file:
```
1-install-wrangler.bat
```

Script ini akan:
- ✅ Install Wrangler CLI secara global
- ✅ Verifikasi instalasi

**Catatan:** Jika ada error "execution policy", buka Command Prompt (CMD) sebagai Administrator dan jalankan manual:
```cmd
npm install -g wrangler
```

---

### **Langkah 2: Setup Cloudflare & Database**

Double-click file:
```
2-setup-cloudflare.bat
```

Script ini akan:
- ✅ Login ke Cloudflare (browser akan terbuka)
- ✅ Membuat database D1 bernama `bisma-db`
- ✅ Menampilkan `database_id`

**PENTING - Setelah script selesai:**

1. **Salin `database_id`** yang muncul di terminal
   ```
   database_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
   ```

2. **Buka file:** `backend\wrangler.toml`

3. **Ganti baris ini:**
   ```toml
   database_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
   ```
   dengan database_id yang Anda salin

4. **Save file** `backend\wrangler.toml`

5. **Tekan Enter** di terminal untuk melanjutkan

Script akan otomatis membuat tabel di database.

---

### **Langkah 3: Deploy Backend**

Double-click file:
```
3-deploy-backend.bat
```

Script ini akan:
- ✅ Install dependencies backend
- ✅ Deploy ke Cloudflare Workers
- ✅ Menampilkan URL backend

**PENTING - Salin URL Backend:**
```
https://bisma-backend.YOUR-NAME.workers.dev
```

Anda akan butuh URL ini nanti (opsional untuk production).

---

### **Langkah 4: Deploy Frontend**

Double-click file:
```
4-deploy-frontend.bat
```

Script ini akan:
- ✅ Install dependencies frontend
- ✅ Build production bundle
- ✅ Deploy ke Cloudflare Pages
- ✅ Menampilkan URL website

**🎉 WEBSITE ANDA SUDAH ONLINE!**

URL akan terlihat seperti:
```
https://bisma-frontend.pages.dev
```

atau

```
https://xxxxxxxx.bisma-frontend.pages.dev
```

---

## 🔄 Update Website (Setelah Edit Kode)

Jika Anda melakukan perubahan pada kode dan ingin update website:

Double-click file:
```
5-redeploy-all.bat
```

Script ini akan:
- ✅ Deploy ulang backend
- ✅ Build ulang frontend
- ✅ Deploy ulang frontend

**Perubahan Anda akan langsung online!**

---

## 📁 Struktur File Batch

```
ghost-tyson/
├── 1-install-wrangler.bat      ← Install Wrangler CLI
├── 2-setup-cloudflare.bat      ← Setup Cloudflare & Database
├── 3-deploy-backend.bat        ← Deploy Backend (Workers)
├── 4-deploy-frontend.bat       ← Deploy Frontend (Pages)
├── 5-redeploy-all.bat          ← Update semua (setelah edit)
└── DEPLOY-GUIDE.md             ← File ini
```

---

## ⚠️ Troubleshooting

### Error: "wrangler is not recognized"
**Solusi:**
1. Buka Command Prompt (CMD) sebagai Administrator
2. Jalankan: `npm install -g wrangler`
3. Restart terminal
4. Coba lagi

### Error: "execution policy"
**Solusi:**
1. Buka PowerShell sebagai Administrator
2. Jalankan: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
3. Coba lagi

### Database error saat deploy
**Solusi:**
1. Pastikan `database_id` di `backend/wrangler.toml` sudah benar
2. Jalankan ulang: `wrangler d1 execute bisma-db --remote --file=db/schema.sql`

### Frontend tidak bisa connect ke backend
**Solusi:**
1. Buka `frontend/vite.config.ts`
2. Pastikan proxy mengarah ke URL backend yang benar
3. Untuk production, backend dan frontend akan otomatis terkoneksi via `/api`

---

## 🎯 Checklist Deployment

- [ ] Install Wrangler (`1-install-wrangler.bat`)
- [ ] Login Cloudflare (`2-setup-cloudflare.bat`)
- [ ] Buat Database D1 (`2-setup-cloudflare.bat`)
- [ ] Update `database_id` di `backend/wrangler.toml`
- [ ] Deploy Backend (`3-deploy-backend.bat`)
- [ ] Deploy Frontend (`4-deploy-frontend.bat`)
- [ ] ✅ Website Online!

---

## 📞 Butuh Bantuan?

Jika ada error atau pertanyaan:
1. Screenshot error message
2. Tanyakan kepada saya
3. Saya akan bantu troubleshoot! 🚀

---

## 🌟 Setelah Online

Website Anda akan tersedia di:
- **URL Utama:** `https://bisma-frontend.pages.dev`
- **Backend API:** `https://bisma-backend.YOUR-NAME.workers.dev`

Anda bisa:
- ✅ Share URL ke teman/dosen
- ✅ Akses dari device manapun
- ✅ Update kapan saja dengan `5-redeploy-all.bat`
- ✅ Gratis selamanya (Cloudflare Free Plan)

**Selamat! Website BISMA Anda sudah online! 🎉**
