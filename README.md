# 📊 Tes Teknis 1 - Analis Data (Mandiri Sekuritas)
**Alifia Ardha Nareswari**

## 📌 Deskripsi
Project ini merupakan bagian dari tes teknis untuk menganalisis **perilaku pengguna, kartu, dan transaksi** menggunakan dataset publik:
- `users_data`
- `cards_data`
- `transaction_data`

Tujuan analisis adalah untuk memahami profil pengguna, pola transaksi, serta faktor-faktor yang mempengaruhi perilaku penggunaan kartu kredit.

---

## 📂 Struktur File
- analysis.sql → berisi query utama analisis (profil user, kartu, transaksi, dan gabungan)
- README.md → dokumentasi project dan petunjuk penggunaan
- Technical Test DA_Alifia Ardha Nareswari.pdf → slide presentasi insight utama hasil analisis
- dashboard.txt → tautan ke dashboard Looker Studio untuk visualisasi ringkas hasil analisis 
---

## 🔎 Langkah Analisis
### 1. Profil Demografi Pengguna
- Jumlah total pengguna
- Distribusi pengguna berdasarkan gender
- Rata-rata pendapatan, total utang, dan skor kredit pengguna
- Rentang umur pengguna
- Distribusi credit score per bucket (misal 100 poin)

### 2. Analisis Kartu
- Jumlah kartu per brand
- Rata-rata credit limit per tipe kartu
- Jumlah kartu ditemukan di dark web
- Rata-rata umur kartu

### 3. Analisis Transaksi
- Total transaksi & nilai transaksi keseluruhan
- Tren jumlah transaksi per hari
- Top 10 kota dengan total transaksi terbesar
- Proporsi transaksi menggunakan chip
- Top 10 MCC (Merchant Category Code) dengan transaksi terbesar

### 4. Analisis Gabungan
- Top 10 pengguna dengan nilai transaksi terbesar
- Rata-rata transaksi per jenis kartu
- Perbandingan pengguna berdasarkan kelompok pendapatan
- Korelasi sederhana antara credit_score & rata-rata nilai transaksi

---

## 📈 Hasil Utama (Insight)
- Transaksi terkonsentrasi di kanal online & akhir pekan, menegaskan pergeseran pola konsumsi digital pengguna. 
- Income group rendah menjadi penggerak utama intensitas transaksi; meskipun nominal per individu kecil, kontribusi agregatnya sangat signifikan. 
- Korelasi antara credit score dan frekuensi transaksi relatif lemah, menunjukkan kualitas kredit lebih dipengaruhi oleh perilaku finansial, bukan sekadar jumlah transaksi. 
- Pola konsumsi digital ini membuka peluang penguatan kanal e-commerce & program loyalitas berbasis weekend.

> Detail insight dapat dilihat pada query SQL (`analysis.sql`) dan dashboard.

---

## 📊 Dashboard
Dashboard dibuat menggunakan **Looker Studio**:  
👉 https://lookerstudio.google.com/reporting/03685932-0d27-4773-810f-25dddc303d71  

📌 Catatan:  
Dataset `transaction_data` memiliki total 26.611.830 baris (>1GB).  
Untuk keperluan eksplorasi visual di Looker Studio digunakan **subset data (6.619 baris)** agar performa tetap optimal.  
Analisis SQL tetap dilakukan pada dataset lengkap di PostgreSQL.

---

## 🛠️ Tools
- PostgreSQL (pgAdmin4) untuk query & analisis
- Looker Studio untuk visualisasi
- SQL sebagai bahasa utama analisis

---

## 🚀 Cara Menjalankan
1. Buat database PostgreSQL dengan nama `dataset`
2. Jalankan script SQL pada file `create_tables.sql`
3. Import data CSV menggunakan perintah:
   ```sql
   \copy users_data FROM 'users_data.csv' DELIMITER ',' CSV HEADER;
   \copy cards_data FROM 'cards_data.csv' DELIMITER ',' CSV HEADER;
   \copy transaction_data FROM 'transaction_data.csv' DELIMITER ',' CSV HEADER;
4. Jalankan query di `analysis.sql` untuk analisis.
5. Gunakan hasil query untuk presentasi (Technical Test DA_Alifia Ardha Nareswari.pdf) & dashboard.

---

📌 Catatan: Project ini dibuat khusus untuk Tes Teknis Mandiri Sekuritas (Agustus 2025).
