📊 ANALISIS PERBANDINGAN AKSES AIR MINUM LAYAK DAN SANITASI LAYAK DI INDONESIA TAHUN 2025

#Deskripsi Proyek

Proyek ini merupakan tugas kelompok mata kuliah **Visualisasi Data dan Informasi** yang membahas perbandingan akses rumah tangga terhadap air minum layak dan sanitasi layak di Indonesia berdasarkan data Badan Pusat Statistik (BPS) tahun 2025.

Penelitian ini bertujuan untuk mengetahui perbedaan akses air minum layak dan sanitasi layak antarprovinsi, melihat hubungan antara kedua indikator tersebut, serta mengidentifikasi kesenjangan akses air minum layak antara wilayah perkotaan dan perdesaan.

Pengolahan dan analisis data dilakukan menggunakan bahasa pemrograman R, sedangkan hasil analisis disajikan melalui visualisasi data dan poster infografis.

#Tujuan SDGs

Proyek ini berfokus pada **Sustainable Development Goals (SDGs) 6: Air Bersih dan Sanitasi Layak**.

Tujuan utama SDGs 6 adalah menjamin ketersediaan serta pengelolaan air bersih dan sanitasi yang berkelanjutan untuk semua.

Indikator yang dianalisis meliputi:

1. Persentase rumah tangga yang memiliki akses terhadap air minum layak.
2. Persentase rumah tangga yang memiliki akses terhadap sanitasi layak.
3. Perbedaan akses air minum layak antara wilayah perkotaan dan perdesaan.

Cakupan analisis meliputi 38 provinsi di Indonesia pada tahun 2025.

#Anggota Kelompok 8

| No. | Nama Anggota | NIM |
|---|---|---|
| 1 | Hilma Nur Wildatinnisa | K1D025084 |
| 2 | Elhan Della Yolanda | K1D025090 |
| 3 | Farisya Zhaafirah Tantian | K1D025109 |
| 4 | Denilson Dwi Putra Tinambunan | K1D025110 |
| 5 | Fina Zahroh | K1D015112 |

#Struktur Repositori

```text
tugas-visdat-kelompok-8/
│
├── data_visdat.R
│
├── Persentase Rumah Tangga yang Memiliki Akses
│   terhadap Sanitasi Layak Menurut Provinsi
│   dan Klasifikasi Desa, 2025.csv
│
├── Persentase Rumah Tangga yang Memiliki Akses
│   terhadap Sumber Air Minum Layak Menurut
│   Provinsi dan Klasifikasi Desa, 2025.csv
│
├── Infografis Visdat (2).png
│
├── PPT PROJECT VISDAT KEL 8.pdf
│
└── README.md
```

#Metode Analisis dan Visualisasi

Proyek ini menggunakan beberapa metode pengolahan dan analisis data, yaitu:

1. **Statistik Deskriptif:** Menghitung rata-rata, median, nilai minimum, maksimum, dan standar deviasi.
2. **Visualisasi Perbandingan:** Membandingkan persentase akses air minum layak dan sanitasi layak pada setiap provinsi.
3. **Scatter Plot:** Menampilkan hubungan antara akses air minum layak dan sanitasi layak.
4. **Analisis Kesenjangan:** Mengukur selisih akses air minum layak antara perkotaan dan perdesaan.
5. **Korelasi Spearman:** Mengukur arah dan kekuatan hubungan antara akses air minum layak dan sanitasi layak.

#Sumber Data

Data yang digunakan dalam proyek ini bersumber dari Badan Pusat Statistik (BPS).

1. [Data Persentase Rumah Tangga dengan Akses Sanitasi Layak](https://share.google/r3QNGkStQKfubKpcU)
2. [Data Persentase Rumah Tangga dengan Akses Sumber Air Minum Layak](https://share.google/eYxSuboFUnuSG3dEu)

Periode data: Tahun 2025.

Cakupan wilayah: 38 provinsi di Indonesia.

#Petunjuk Menjalankan Program R

Untuk menjalankan program analisis dan visualisasi data, ikuti langkah berikut:

1. Persiapkan aplikasi

- Install R.
- Install RStudio.
- Download atau clone repositori GitHub ini.

2. Install package

Buka RStudio, kemudian jalankan perintah berikut:

```r
install.packages(c("ggplot2", "dplyr", "tidyr"))
```

3. Buka file program

Buka file `data_visdat.R` menggunakan RStudio.

4. Persiapkan dataset

Pastikan kedua file CSV berada dalam folder yang sama dengan file `data_visdat.R`.

5. Jalankan program

Jalankan kode R dari bagian awal sampai akhir menggunakan tombol Run atau Source.

6. Lihat hasil analisis

Hasil yang diperoleh meliputi:
- Statistik deskriptif.
- Grafik perbandingan air minum dan sanitasi.
- Grafik hubungan air minum dan sanitasi.
- Grafik kesenjangan perkotaan dan perdesaan.
- Hasil analisis korelasi Spearman.

Grafik juga disimpan dalam format PNG melalui fungsi `ggsave()`.

#Tools yang Digunakan

- R
- RStudio
- Package ggplot2
- Package dplyr
- Package tidyr
- GitHub
- Microsoft PowerPoint

#Kontribusi

Denilson Dwi Putra Tinambunan (K1D025110)

Bertanggung jawab dalam pengumpulan dan pengelolaan dataset, penyusunan sintaks R, serta repositori GitHub untuk mendokumentasikan hasil proyek kelompok.

---

**Mata Kuliah:** Visualisasi Data dan Informasi  
**Topik:** SDGs 6 – Air Bersih dan Sanitasi Layak  
**Sumber Data:** Badan Pusat Statistik (BPS)  
**Tahun:** 2025
