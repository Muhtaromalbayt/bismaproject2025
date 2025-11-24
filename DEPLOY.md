# 🚀 Panduan Deploy BISMA ke Cloudflare

## Langkah 1: Install Wrangler CLI

Buka terminal dan jalankan:

```bash
npm install -g wrangler
```

Tunggu sampai selesai, lalu verifikasi:

```bash
wrangler --version
```

---

## Langkah 2: Login ke Cloudflare

```bash
wrangler login
```

Ini akan membuka browser. Login dengan akun Cloudflare Anda (atau buat akun baru di https://dash.cloudflare.com/sign-up jika belum punya).

---

## Langkah 3: Buat Database D1

Jalankan perintah ini untuk membuat database:

```bash
wrangler d1 create bisma-db
```

**PENTING:** Salin `database_id` yang muncul. Contoh output:
```
✅ Successfully created DB 'bisma-db'!

[[d1_databases]]
binding = "DB"
database_name = "bisma-db"
database_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
```

---

## Langkah 4: Update Backend Configuration

1. Buka file `backend/wrangler.toml`
2. Ganti `database_id` dengan ID yang Anda salin tadi:

```toml
[[d1_databases]]
binding = "DB"
database_name = "bisma-db"
database_id = "PASTE_ID_ANDA_DI_SINI"
```

---

## Langkah 5: Inisialisasi Database Schema

Jalankan perintah ini untuk membuat tabel di database:

```bash
wrangler d1 execute bisma-db --remote --file=db/schema.sql
```

Anda akan melihat output seperti:
```
🌀 Executing on remote database bisma-db (xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx):
🌀 To execute on your local development database, pass the --local flag to 'wrangler d1 execute'
✅ Executed 3 commands in 0.5s
```

---

## Langkah 6: Deploy Backend (Cloudflare Workers)

Masuk ke folder backend dan deploy:

```bash
cd backend
npm install
npm run deploy
```

**PENTING:** Salin URL Worker yang muncul. Contoh:
```
✨  Built successfully!
✨  Successfully published your script to
 https://bisma-backend.YOUR-SUBDOMAIN.workers.dev
```

---

## Langkah 7: Update Frontend Configuration

1. Buka file `frontend/vite.config.ts`
2. Untuk production, kita perlu menambahkan environment variable

Buat file `frontend/.env.production`:

```env
VITE_API_URL=https://bisma-backend.YOUR-SUBDOMAIN.workers.dev
```

Ganti `YOUR-SUBDOMAIN` dengan URL worker Anda.

---

## Langkah 8: Build Frontend

```bash
cd frontend
npm install
npm run build
```

Ini akan membuat folder `dist` dengan file production-ready.

---

## Langkah 9: Deploy Frontend (Cloudflare Pages)

```bash
npx wrangler pages deploy dist --project-name bisma-frontend
```

Ikuti prompt:
- Pilih "Create a new project" jika pertama kali
- Nama project: `bisma-frontend`
- Production branch: `main`

**Output:**
```
✨ Success! Uploaded 2 files (1.23 sec)

✨ Deployment complete! Take a peek over at https://bisma-frontend.pages.dev
```

---

## Langkah 10: Setup CORS (Jika Diperlukan)

Jika frontend dan backend di domain berbeda, pastikan CORS sudah aktif di `backend/src/index.ts`:

```typescript
import { cors } from 'hono/cors';
app.use('/*', cors());
```

(Sudah ada di kode kita ✅)

---

## Langkah 11: Test Website

Buka URL yang diberikan Cloudflare Pages:
```
https://bisma-frontend.pages.dev
```

atau

```
https://YOUR-CUSTOM-NAME.pages.dev
```

---

## 🎉 Website Anda Sudah Online!

### URL yang Anda Dapatkan:
- **Frontend:** `https://bisma-frontend.pages.dev`
- **Backend API:** `https://bisma-backend.YOUR-SUBDOMAIN.workers.dev`

### Langkah Selanjutnya (Opsional):

#### Custom Domain
1. Buka Cloudflare Dashboard
2. Pages → bisma-frontend → Custom domains
3. Tambahkan domain Anda (misal: `bisma.example.com`)

#### Environment Variables
Jika perlu update API URL:
1. Pages → bisma-frontend → Settings → Environment variables
2. Tambahkan `VITE_API_URL` dengan nilai URL backend Anda

---

## Troubleshooting

### Error: "Database not found"
- Pastikan `database_id` di `backend/wrangler.toml` sudah benar
- Jalankan ulang: `wrangler d1 execute bisma-db --remote --file=db/schema.sql`

### Error: "CORS policy"
- Pastikan backend sudah deploy dengan CORS enabled
- Cek `backend/src/index.ts` ada `app.use('/*', cors())`

### Frontend tidak bisa connect ke API
- Pastikan URL API di environment variable benar
- Cek Network tab di browser DevTools

---

## Perintah Berguna

```bash
# Lihat logs backend
wrangler tail bisma-backend

# Update backend
cd backend && npm run deploy

# Update frontend
cd frontend && npm run build && npx wrangler pages deploy dist --project-name bisma-frontend

# Lihat database
wrangler d1 execute bisma-db --remote --command="SELECT * FROM soal"
```

---

## 📞 Butuh Bantuan?

Jika ada error, screenshot dan tanyakan! Saya siap membantu. 🚀
