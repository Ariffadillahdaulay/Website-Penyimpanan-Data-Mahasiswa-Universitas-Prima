# TP7: ERD dan Migration Domain Capstone

**Capstone:** Data Mahasiswa Universitas Prima
**Fitur:** pengisian KRS (Kartu Rencana Studi)

## 1. ERD

```mermaid
erDiagram
    MAHASISWAS ||--o{ KRS : mengisi
    MATA_KULIAHS ||--o{ KRS : diambil
    MAHASISWAS {
        bigint id PK
        string nim UK
        string nama
        string prodi
        int angkatan
    }
    MATA_KULIAHS {
        bigint id PK
        string kode UK
        string nama
        int sks
        int kuota
    }
    KRS {
        bigint id PK
        bigint mahasiswa_id FK
        bigint mata_kuliah_id FK
        string tahun_ajaran
        string semester
    }
```

## 2. Relasi dan kardinalitas

| Relasi | Kardinalitas | Foreign key |
|---|---|---|
| mahasiswas ke krs | 1 : 0..N | krs.mahasiswa_id |
| mata_kuliahs ke krs | 1 : 0..N | krs.mata_kuliah_id |

Mahasiswa dan mata kuliah berelasi many-to-many melalui `krs`. Setiap baris `krs` wajib memiliki tepat satu mahasiswa dan satu mata kuliah.

## 3. Keputusan constraint

- **NOT NULL:** semua kolom domain wajib diisi.
- **UNIQUE:** `nim` (sudah ada dari migration sebelumnya), `kode`, serta gabungan mahasiswa, mata kuliah, tahun ajaran, dan semester agar KRS tidak ganda.
- **CHECK:** `sks` 1 sampai 6, `kuota` lebih dari 0, `semester` ganjil atau genap.
- **ON DELETE RESTRICT:** mahasiswa atau mata kuliah yang punya KRS tidak bisa dihapus, agar riwayat akademik tidak hilang.

## 4. Alasan index

`idx_krs_peserta (mata_kuliah_id, tahun_ajaran, semester)` mempercepat daftar peserta kelas dan penghitungan kuota. Pencarian KRS per mahasiswa sudah terlayani oleh unique index yang diawali `mahasiswa_id`, sehingga tidak perlu index tambahan.

## 5. Transaction: pengambilan KRS

Pengambilan beberapa mata kuliah harus berhasil semua atau batal semua. Dalam satu transaction, sistem mengunci baris mata kuliah (`SELECT ... FOR UPDATE`) berurutan berdasarkan id, menghitung peserta pada periode tersebut, memastikan kuota masih tersedia, lalu menyimpan KRS. Jika satu mata kuliah penuh atau sudah diambil, seluruh perubahan di-rollback. Penguncian mencegah dua mahasiswa merebut kursi terakhir secara bersamaan, sedangkan urutan kunci yang konsisten mengurangi risiko deadlock.

*Status: rancangan data; kode transaction belum diimplementasikan pada aplikasi.*
