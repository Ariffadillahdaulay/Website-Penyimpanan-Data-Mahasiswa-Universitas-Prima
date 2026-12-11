# Data Mahasiswa Universitas Prima (Rails API Mode)

## Jalankan di komputer (Ruby 3.2+)
    bundle install
    ruby bin/rails db:migrate
    ruby bin/rails server
Buka http://localhost:3000 (web) dan http://localhost:3000/api-docs/ (Swagger).

## Online-kan (Render)
1. Upload isi folder ini ke repository GitHub (Dockerfile berada di root).
2. Di render.com buat PostgreSQL, salin "Internal Database URL".
3. Buat Web Service dari repository tersebut (Render memakai Dockerfile), region sama dengan database.
4. Tambahkan environment variable:
   - DATABASE_URL = URL dari langkah 2
   - SECRET_KEY_BASE = teks acak panjang (minimal 64 karakter)
5. Deploy, lalu buka alamat https://....onrender.com

## Endpoint
| Method | URL | Fungsi |
|---|---|---|
| GET | /api/mahasiswas | Membaca |
| POST | /api/mahasiswas | Menambah |
| DELETE | /api/mahasiswas/:id | Menghapus |

Postman: Import postman_collection.json, ganti variabel base_url dengan alamat online.

Catatan: belum ada login, jadi siapa pun yang tahu alamatnya bisa menambah/menghapus. Pakai data contoh saja.
