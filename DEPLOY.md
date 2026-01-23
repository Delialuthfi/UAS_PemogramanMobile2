# Panduan Deploy ke Netlify

## Cara 1: Drag & Drop (Manual) - RECOMMENDED

### Langkah-langkah:

1. **Build aplikasi lokal:**
   ```bash
   flutter build web --release
   ```

2. **Buka folder build:**
   ```
   build/web
   ```

3. **Deploy ke Netlify:**
   - Buka https://app.netlify.com
   - Login/Signup
   - Klik "Add new site" → "Deploy manually"
   - Drag & drop seluruh isi folder `build/web`

4. **Selesai!** URL akan diberikan seperti: `https://random-name.netlify.app`

---

## Cara 2: GitHub + Netlify (Auto Deploy)

Project ini sudah dikonfigurasi dengan script build untuk Netlify.

### Langkah-langkah:

1. **Push project ke GitHub**

2. **Di Netlify:**
   - Klik "Add new site" → "Import an existing project"
   - Pilih repository GitHub
   - Netlify akan otomatis membaca `netlify.toml`
   - Klik Deploy

3. **Tunggu build selesai** (±5-10 menit pertama kali karena install Flutter)

### File Konfigurasi yang sudah disiapkan:
- `netlify.toml` - Konfigurasi utama Netlify
- `scripts/netlify_build.sh` - Script untuk install Flutter & build
- `web/_redirects` - Handle SPA routing
- `web/_headers` - Security headers

---

## Cara 3: Netlify CLI

### Install Netlify CLI:
```bash
npm install -g netlify-cli
```

### Deploy:
```bash
# Build dulu
flutter build web --release

# Deploy
netlify deploy --prod --dir=build/web
```

---

## Tips

- Rename site: Site settings → Change site name
- Custom domain: Domain settings → Add custom domain
- HTTPS otomatis aktif dari Netlify
