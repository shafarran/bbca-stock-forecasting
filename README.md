# Forecasting Harga Saham BBCA (Time Series Analysis) 📈

Repository ini berisi proyek akhir mata kuliah **Metode Peramalan** (Departemen Matematika, Universitas Indonesia). Proyek ini bertujuan untuk memodelkan dan meramalkan harga saham **PT Bank Central Asia Tbk (BBCA)** untuk periode 12 bulan ke depan (Juli 2024 - Juni 2025).

## 📌 Latar Belakang
Saham BBCA merupakan salah satu saham *blue chip* terbesar di Indonesia. Analisis ini menggunakan data historis 9 tahun untuk memprediksi tren masa depan guna membantu pengambilan keputusan investasi.

## 📂 Dataset
* **Sumber:** [Yahoo Finance](https://finance.yahoo.com/)
* **Periode:** Juli 2015 - Juni 2024 (Data Bulanan)
* **Jumlah Observasi:** 108 data
* **Variabel:** Harga penutupan (*Close Price*)

## 🛠️ Metodologi
Analisis dilakukan menggunakan **R Studio** dengan pendekatan **Box-Jenkins**. Tahapan analisis meliputi:

1.  **Pra-pemrosesan Data:**
    * Pengecekan stasioneritas menggunakan **Augmented Dickey-Fuller (ADF) Test**.
    * Penanganan ketidakstasioneran melalui proses *Differencing* ($d=1$).
2.  **Identifikasi Model:**
    * Analisis plot ACF, PACF, dan EACF.
    * Kandidat model: ARIMA(0,1,0), ARIMA(0,1,1), ARIMA(1,1,1), ARIMA(1,1,2), dan ARIMA(2,1,2).
3.  **Pemilihan Model Terbaik:**
    * Menggunakan kriteria **AIC (Akaike Information Criterion)** dan **BIC**.
    * Perbandingan dengan metode pembanding: **Simple Exponential Smoothing (SES)**.
4.  **Diagnostik Model:**
    * Uji asumsi residual (White Noise & Distribusi Normal) menggunakan **Ljung-Box Test**.

## 📊 Hasil Analisis

### 1. Perbandingan Model
Berdasarkan nilai AIC dan BIC terkecil, model **ARIMA** terbukti jauh lebih baik dibandingkan Simple Exponential Smoothing (SES).

| Model | AIC | BIC | Keputusan |
| :--- | :--- | :--- | :--- |
| **ARIMA(2,1,2)** | **1504.45** | **1520.43** | ✅ **Terpilih** |
| SES | 1739.95 | 1748.00 | ❌ Ditolak |

### 2. Hasil Forecasting
Model ARIMA(2,1,2) memprediksi tren kenaikan harga saham yang konsisten untuk periode Juli 2024 - Juni 2025.

> *Insight: Meskipun terdapat fluktuasi jangka pendek, tren jangka panjang BBCA menunjukkan pergerakan positif (bullish), didukung oleh drift parameter pada model.*

*(Anda bisa menambahkan screenshot grafik forecasting dari PDF di sini)*

## 💻 Tech Stack
* **Language:** R
* **Libraries:** `tseries`, `forecast`, `TSA`
* **Tools:** R Studio

## 📝 Authors
* **Shafa Arrantisi Setiawan** (Statistics UI)
* Syindi Tri Utami (Statistics UI)

---
*Disclaimer: Proyek ini dibuat untuk tujuan akademis. Keputusan investasi saham sepenuhnya merupakan tanggung jawab individu.*
