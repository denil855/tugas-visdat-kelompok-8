# PROJECT VISUALISASI DATA DAN INFORMASI
# SDGs 6: AIR BERSIH DAN SANITASI LAYAK
# Data BPS tahun 2025 | Unit analisis: 38 provinsi

# Paket (jalankan satu kali jika belum terpasang):
install.packages(c("ggplot2", "dplyr", "tidyr"))

# 1. MEMANGGIL PACKAGE
library(ggplot2)
library(dplyr)
library(tidyr)

# 2. IMPORT DATA
# Data air minum: baris data dimulai setelah 4 baris metadata
air_raw <- read.csv(
  "E:/dwonload chrome/Persentase Rumah Tangga yang Memiliki Akses terhadap Sumber Air Minum Layak Menurut Provinsi dan Klasifikasi Desa, 2025.csv",
  skip = 4,
  header = FALSE,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("-", "", "NA"),
  fileEncoding = "UTF-8-BOM"
)

# Data sanitasi: baris data dimulai setelah 3 baris metadata
# Dataset ini memiliki 2 kolom: provinsi dan total sanitasi layak.
sanitasi_raw <- read.csv(
  "E:/dwonload chrome/Persentase Rumah Tangga yang Memiliki Akses terhadap Sanitasi Layak Menurut Provinsi dan Klasifikasi Desa, 2025.csv",
  skip = 4,
  header = FALSE,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("-", "", "NA"),
  fileEncoding = "UTF-8-BOM"
)

# 3. MEMBERIKAN NAMA KOLOM SESUAI STRUKTUR CSV
stopifnot(ncol(air_raw) == 4)
stopifnot(ncol(sanitasi_raw) == 4)

names(air_raw) <- c("provinsi", "air_perkotaan", "air_perdesaan", "air_total")
names(sanitasi_raw) <- c(
  "provinsi", "sanitasi_perkotaan", "sanitasi_perdesaan", "sanitasi_total"
)

# 4. MELIHAT DATA AWAL DAN STRUKTUR DATA
head(air_raw)
head(sanitasi_raw)

str(air_raw)
str(sanitasi_raw)

dim(air_raw)
dim(sanitasi_raw)

names(air_raw)
names(sanitasi_raw)

# 5. PEMERIKSAAN KUALITAS DATA
# 5.1 Merapikan nama provinsi (REKONSTRUKSI - sesuaikan dengan kode asli Anda)
air <- air_raw %>%
  mutate(provinsi = toupper(trimws(provinsi)))

sanitasi <- sanitasi_raw %>%
  mutate(provinsi = toupper(trimws(provinsi)))

# 5.2 Memeriksa duplikat provinsi
cat("Duplikat provinsi pada data air:",
    sum(duplicated(air$provinsi)), "\n")

cat("Duplikat provinsi pada data sanitasi:",
    sum(duplicated(sanitasi$provinsi)), "\n")

# 5.3 Memeriksa nilai persentase di luar rentang 0-100
cat("Nilai air minum di luar rentang 0-100:\n")
print(
  air %>%
    filter(
      if_any(
        c(air_perkotaan, air_perdesaan, air_total),
        ~ !is.na(.) & (. < 0 | . > 100)
      )
    )
)

cat("Nilai sanitasi di luar rentang 0-100:\n")
print(
  sanitasi %>%
    filter(
      !is.na(sanitasi_total) &
        (sanitasi_total < 0 | sanitasi_total > 100)
    )
)

# 6. MEMISAHKAN DATA NASIONAL DAN DATA PROVINSI
# Baris INDONESIA disimpan untuk informasi nasional,
# tetapi tidak digunakan sebagai satu observasi provinsi.
air_nasional <- air %>% filter(provinsi == "INDONESIA")
sanitasi_nasional <- sanitasi %>% filter(provinsi == "INDONESIA")

air_provinsi <- air %>% filter(provinsi != "INDONESIA")
sanitasi_provinsi <- sanitasi %>% filter(provinsi != "INDONESIA")

# Memastikan setiap provinsi hanya muncul satu kali
stopifnot(!anyDuplicated(air_provinsi$provinsi))
stopifnot(!anyDuplicated(sanitasi_provinsi$provinsi))

# 7. MENGGABUNGKAN DATASET BERDASARKAN PROVINSI
data_gabungan <- inner_join(
  air_provinsi,
  sanitasi_provinsi,
  by = "provinsi"
)

# Memeriksa hasil join
head(data_gabungan)
dim(data_gabungan)
#View(data_gabungan)

# Memastikan 38 provinsi berhasil digabung
cat("Jumlah provinsi hasil penggabungan:", nrow(data_gabungan), "\n")
stopifnot(nrow(data_gabungan) == 38)

# Memeriksa missing value setelah penggabungan
cat("Missing value setelah join:\n")
print(colSums(is.na(data_gabungan)))

# 8. EKSPLORASI DAN STATISTIK DESKRIPTIF
summary(data_gabungan)

# Rata-rata, median, minimum, maksimum, dan standar deviasi
statistik_deskriptif <- data_gabungan %>%
  summarise(
    Jumlah_Provinsi = n(),
    Rata_Air_Total = mean(air_total, na.rm = TRUE),
    Median_Air_Total = median(air_total, na.rm = TRUE),
    Min_Air_Total = min(air_total, na.rm = TRUE),
    Max_Air_Total = max(air_total, na.rm = TRUE),
    SD_Air_Total = sd(air_total, na.rm = TRUE),
    Rata_Sanitasi_Total = mean(sanitasi_total, na.rm = TRUE),
    Median_Sanitasi_Total = median(sanitasi_total, na.rm = TRUE),
    Min_Sanitasi_Total = min(sanitasi_total, na.rm = TRUE),
    Max_Sanitasi_Total = max(sanitasi_total, na.rm = TRUE),
    SD_Sanitasi_Total = sd(sanitasi_total, na.rm = TRUE)
  )

print(statistik_deskriptif)

# VISUALISASI 1
# PERBANDINGAN AKSES AIR MINUM DAN SANITASI PER PROVINSI
data_long <- data_gabungan %>%
  select(provinsi, air_total, sanitasi_total) %>%
  pivot_longer(
    cols = c(air_total, sanitasi_total),
    names_to = "indikator",
    values_to = "persentase"
  ) %>%
  mutate(
    indikator = recode(
      indikator,
      air_total = "Air Minum Layak",
      sanitasi_total = "Sanitasi Layak"
    )
  )

grafik1 <- ggplot(
  data_long,
  aes(
    x = reorder(provinsi, persentase, FUN = mean, na.rm = TRUE),
    y = persentase,
    fill = indikator
  )
) +
  geom_col(position = position_dodge(width = 0.8), width = 0.75) +
  coord_flip() +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Akses Air Minum Layak dan Sanitasi Layak",
    subtitle = "Perbandingan antarprovinsi, Indonesia 2025",
    x = "Provinsi",
    y = "Rumah tangga dengan akses layak (%)",
    fill = "Indikator",
    caption = "Sumber: BPS, data tahun 2025"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold"),
    axis.text.y = element_text(size = 7),
    legend.position = "top"
  )

print(grafik1)

# VISUALISASI 2
# HUBUNGAN AIR MINUM LAYAK DAN SANITASI LAYAK
grafik2 <- ggplot(
  data_gabungan,
  aes(x = air_total, y = sanitasi_total)
) +
  geom_point(size = 3, alpha = 0.8) +
  geom_smooth(method = "lm", se = TRUE) +
  scale_x_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 10)
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 10)
  ) +
  labs(
    title = "Hubungan Akses Air Minum dan Sanitasi Layak",
    subtitle = "38 provinsi di Indonesia, tahun 2025",
    x = "Akses air minum layak (%)",
    y = "Akses sanitasi layak (%)",
    caption = "Sumber: BPS, data tahun 2025"
  ) +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold"))

print(grafik2)

# VISUALISASI 3
# KESENJANGAN AKSES AIR MINUM PERKOTAAN DAN PERDESAAN
data_gap_air <- data_gabungan %>%
  mutate(gap_air = air_perkotaan - air_perdesaan) %>%
  filter(!is.na(gap_air))   # DKI Jakarta keluar karena tidak ada data perdesaan

grafik3 <- ggplot(
  data_gap_air,
  aes(x = reorder(provinsi, gap_air), y = gap_air)
) +
  geom_col(fill = "steelblue", width = 0.75) +
  coord_flip() +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Kesenjangan Akses Air Minum Layak",
    subtitle = "Selisih perkotaan dikurangi perdesaan, tahun 2025",
    x = "Provinsi",
    y = "Selisih (poin persentase)",
    caption = "Sumber: BPS, data tahun 2025. DKI Jakarta tidak ditampilkan (tidak ada data perdesaan)"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold"),
    axis.text.y = element_text(size = 7)
  )

print(grafik3)

# 9. ANALISIS STATISTIK: KORELASI SPEARMAN
alpha <- 0.05

data_korelasi <- data_gabungan %>%
  filter(
    !is.na(air_total),
    !is.na(sanitasi_total)
  )

hasil_korelasi <- cor.test(
  data_korelasi$air_total,
  data_korelasi$sanitasi_total,
  method = "spearman",
  exact = FALSE
)

print(hasil_korelasi)

rho <- unname(hasil_korelasi$estimate)
p_value <- hasil_korelasi$p.value

cat("\nHASIL KORELASI SPEARMAN\n")
cat("Jumlah observasi:", nrow(data_korelasi), "\n")
cat("Koefisien Spearman (rho):", round(rho, 4), "\n")
cat("P-value:", round(p_value, 4), "\n")
cat("Taraf signifikansi:", alpha, "\n")

# Kategori kekuatan hubungan berdasarkan nilai absolut rho
abs_rho <- abs(rho)

if (abs_rho < 0.20) {
  kategori <- "Sangat lemah"
} else if (abs_rho < 0.40) {
  kategori <- "Lemah"
} else if (abs_rho < 0.60) {
  kategori <- "Sedang"
} else if (abs_rho < 0.80) {
  kategori <- "Kuat"
} else {
  kategori <- "Sangat kuat"
}

cat("Kekuatan hubungan:", kategori, "\n")

if (rho > 0) {
  cat("Arah hubungan: Positif\n")
} else if (rho < 0) {
  cat("Arah hubungan: Negatif\n")
} else {
  cat("Arah hubungan: Tidak ada hubungan monotonik\n")
}

if (p_value < alpha) {
  cat("Keputusan: Tolak H0\n")
  cat("Kesimpulan: Terdapat hubungan yang signifikan secara statistik.\n")
} else {
  cat("Keputusan: Gagal menolak H0\n")
  cat("Kesimpulan: Bukti hubungan yang signifikan belum cukup.\n")
}

# 10. DATA STORYTELLING / TEMUAN UTAMA
# Provinsi dengan akses air minum tertinggi dan terendah
air_tertinggi <- data_gabungan %>% slice_max(air_total, n = 1, with_ties = TRUE)
air_terendah  <- data_gabungan %>% slice_min(air_total, n = 1, with_ties = TRUE)

# Provinsi dengan akses sanitasi tertinggi dan terendah
sanitasi_tertinggi <- data_gabungan %>% slice_max(sanitasi_total, n = 1, with_ties = TRUE)
sanitasi_terendah  <- data_gabungan %>% slice_min(sanitasi_total, n = 1, with_ties = TRUE)

# Provinsi dengan gap air minum terbesar dan terkecil
gap_terbesar <- data_gap_air %>% slice_max(gap_air, n = 1, with_ties = TRUE)
gap_terkecil <- data_gap_air %>% slice_min(gap_air, n = 1, with_ties = TRUE)

cat("\n--- Akses air minum tertinggi ---\n")
print(air_tertinggi)

cat("\n--- Akses air minum terendah ---\n")
print(air_terendah)

cat("\n--- Akses sanitasi tertinggi ---\n")
print(sanitasi_tertinggi)

cat("\n--- Akses sanitasi terendah ---\n")
print(sanitasi_terendah)

cat("\n--- Gap air minum terbesar ---\n")
print(gap_terbesar)

cat("\n--- Gap air minum terkecil ---\n")
print(gap_terkecil)

cat("\n--- Data nasional BPS ---\n")
print(air_nasional)
print(sanitasi_nasional)

# Ringkasan untuk membantu penulisan kesimpulan
cat("Rata-rata air minum layak antarprovinsi:",
    round(mean(data_gabungan$air_total, na.rm = TRUE), 2), "%\n")
cat("Rata-rata sanitasi layak antarprovinsi:",
    round(mean(data_gabungan$sanitasi_total, na.rm = TRUE), 2), "%\n")
cat("Korelasi Spearman:", round(rho, 3), "\n")
cat("P-value:", round(p_value, 4), "\n")