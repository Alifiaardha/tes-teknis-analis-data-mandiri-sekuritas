/* ============================================================
   TES TEKNIS ANALIS DATA
   Dataset: users_data, cards_data, transactions_data
   Tujuan: Menganalisis perilaku pengguna & transaksi
   ============================================================ */

---------------------------------------------------------------
-- 1. PROFIL DEMOGRAFI PENGGUNA
---------------------------------------------------------------

-- Jumlah total pengguna
SELECT COUNT(*) AS total_users FROM users_data;

-- Distribusi pengguna berdasarkan gender
SELECT gender, COUNT(*) AS total_users
FROM users_data
GROUP BY gender
ORDER BY total_users DESC;

-- Rata-rata pendapatan, utang, dan skor kredit pengguna
SELECT 
    ROUND(AVG(REPLACE(REPLACE(yearly_income, '$',''), ',', '')::numeric), 2) AS avg_income,
    ROUND(AVG(REPLACE(REPLACE(total_debt, '$',''), ',', '')::numeric), 2) AS avg_debt,
    ROUND(AVG(credit_score::numeric), 2) AS avg_credit_score
FROM users_data;

-- Rentang umur pengguna
SELECT MIN(current_age::int) AS min_age,
       MAX(current_age::int) AS max_age,
       ROUND(AVG(current_age::numeric),2) AS avg_age
FROM users_data;

-- Distribusi credit score per bucket (misal 100 poin)
SELECT (credit_score::int/100)*100 AS score_bucket,
       COUNT(*) AS total_users
FROM users_data
GROUP BY score_bucket
ORDER BY score_bucket;

---------------------------------------------------------------
-- 2. ANALISIS KARTU
---------------------------------------------------------------

-- Jumlah kartu per brand
SELECT card_brand, COUNT(*) AS total_cards
FROM cards_data
GROUP BY card_brand
ORDER BY total_cards DESC;

-- Rata-rata credit limit per tipe kartu
SELECT 
    card_type, 
    ROUND(AVG(REPLACE(REPLACE(credit_limit, '$',''), ',', '')::numeric), 2) AS avg_credit_limit
FROM cards_data
GROUP BY card_type
ORDER BY avg_credit_limit DESC;

-- Jumlah kartu ditemukan di dark web
SELECT card_on_dark_web, COUNT(*) AS total_cards
FROM cards_data
GROUP BY card_on_dark_web;

-- Rata-rata umur kartu
SELECT 
    ROUND(AVG(EXTRACT(YEAR FROM AGE(CURRENT_DATE, to_date(acct_open_date, 'MM/YYYY')))), 2) 
    AS avg_card_age_years
FROM cards_data;


---------------------------------------------------------------
-- 3. ANALISIS TRANSAKSI
---------------------------------------------------------------

-- Total transaksi & nilai transaksi keseluruhan
SELECT COUNT(*) AS total_transaction,
       ROUND(SUM(REPLACE(REPLACE(amount,'$',''),',','')::numeric),2) AS total_amount
FROM transaction_data;

-- Tren jumlah transaksi per hari
SELECT 
    date::date AS day,
    COUNT(*) AS total_transaction
FROM transaction_data
GROUP BY day
ORDER BY day;

-- 10 kota dengan total transaksi terbesar
SELECT merchant_city, 
       ROUND(SUM(REPLACE(REPLACE(amount,'$',''),',','')::numeric),2) AS total_amount
FROM transaction_data
GROUP BY merchant_city
ORDER BY total_amount DESC
LIMIT 10;

-- Proporsi transaksi menggunakan chip
SELECT use_chip, COUNT(*) AS total_transaction
FROM transaction_data
GROUP BY use_chip;

-- 10 MCC (merchant category code) dengan transaksi terbesar
SELECT mcc, 
       ROUND(SUM(REPLACE(REPLACE(amount,'$',''),',','')::numeric),2) AS total_amount,
       COUNT(*) AS total_tx
FROM transaction_data
GROUP BY mcc
ORDER BY total_amount DESC
LIMIT 10;

---------------------------------------------------------------
-- 4. ANALISIS GABUNGAN
---------------------------------------------------------------

-- Top 10 pengguna dengan nilai transaksi terbesar
SELECT u.id AS user_id,
       u.gender,
       u.yearly_income,
       ROUND(SUM(REPLACE(REPLACE(t.amount,'$',''),',','')::numeric),2) AS total_spent
FROM users_data u
JOIN transaction_data t ON u.id = t.client_id
GROUP BY u.id, u.gender, u.yearly_income
ORDER BY total_spent DESC
LIMIT 10;


-- Rata-rata transaksi per jenis kartu
SELECT c.card_type,
       ROUND(AVG(REPLACE(REPLACE(t.amount,'$',''),',','')::numeric),2) AS avg_transaction_value,
       COUNT(t.id) AS total_transactions
FROM transaction_data t
JOIN cards_data c ON t.card_id = c.id
GROUP BY c.card_type
ORDER BY avg_transaction_value DESC;


-- Perbandingan pengguna berdasarkan kelompok pendapatan
SELECT CASE 
          WHEN REPLACE(REPLACE(u.yearly_income,'$',''),',','')::numeric >= 100000 THEN 'High Income'
          WHEN REPLACE(REPLACE(u.yearly_income,'$',''),',','')::numeric <= 50000 THEN 'Low Income'
          ELSE 'Mid Income'
       END AS income_group,
       ROUND(SUM(REPLACE(REPLACE(t.amount,'$',''),',','')::numeric),2) AS total_spent,
       COUNT(DISTINCT u.id) AS total_users
FROM users_data u
JOIN transaction_data t ON u.id = t.client_id
GROUP BY income_group
ORDER BY total_spent DESC;


-- Korelasi sederhana antara credit_score dan rata-rata nilai transaksi
SELECT ROUND(AVG(u.credit_score::numeric),0) AS avg_credit_score,
       ROUND(AVG(REPLACE(REPLACE(t.amount,'$',''),',','')::numeric),2) AS avg_transaction_value
FROM users_data u
JOIN transaction_data t ON u.id = t.client_id;




