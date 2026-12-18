# 1. INSTALL PACKAGE

#install.packages("readxl")
#install.packages("dplyr")
#install.packages("tidyr")
#install.packages("ggplot2")
#install.packages("stringr")
#install.packages("lmtest")
#install.packages("car")


# 2. MEMANGGIL PACKAGE

library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(stringr)
library(lmtest)
library(car) 


# 3. MEMILIH FILE EXCEL

file_ipm <- "C:/Users/HP/Downloads/data ipm jateng.xlsx"
file_tpt <- "C:/Users/HP/OneDrive/Documents/data tpt jateng fiks.xlsx"
file_kemiskinan <- "C:/Users/HP/OneDrive/Documents/data kemiskinan jateng fiks.xlsx"


# 4. IMPORT DATA IPM

data_ipm <- read_excel(
  file_ipm,
  sheet = "IPM Kabupaten Kota"
)


# 5. IMPORT DATA TPT KABUPATEN/KOTA

data_tpt <- read_excel(
  file_tpt,
  sheet = "TPT Kabupaten Kota"
)


# 6. IMPORT DATA KEMISKINAN KABUPATEN/KOTA

data_kemiskinan <- read_excel(
  file_kemiskinan,
  sheet = "Kemiskinan Kab Kota"
)


# 7. IMPORT DATA TINGKAT PROVINSI

ipm_provinsi <- read_excel(
  file_ipm,
  sheet = "IPM Provinsi"
)

tpt_provinsi <- read_excel(
  file_tpt,
  sheet = "TPT Provinsi"
)

kemiskinan_provinsi <- read_excel(
  file_kemiskinan,
  sheet = "Kemiskinan Provinsi"
)


# 8. MELIHAT STRUKTUR DATA

head(data_ipm)
head(data_tpt)
head(data_kemiskinan)

View(data_ipm)
View(data_tpt)
View(data_kemiskinan)

str(data_ipm)
str(data_tpt)
str(data_kemiskinan)


# 9. MELIHAT DIMENSI DATA

dim(data_ipm)
dim(data_tpt)
dim(data_kemiskinan)


# 10. MEMERIKSA MISSING VALUE

colSums(is.na(data_ipm))
colSums(is.na(data_tpt))
colSums(is.na(data_kemiskinan))


# 11. MEMERIKSA DATA DUPLIKAT

sum(duplicated(data_ipm))
sum(duplicated(data_tpt))
sum(duplicated(data_kemiskinan))


# 12. MENYAMAKAN FORMAT KODE BPS

data_ipm <- data_ipm %>%
  mutate(
    Kode = sprintf(
      "%04d",
      as.integer(as.numeric(`Kode BPS Kabupaten/Kota`))
    )
  )

data_tpt <- data_tpt %>%
  mutate(
    Kode = sprintf(
      "%04d",
      as.integer(as.numeric(`Kode BPS`))
    )
  )

data_kemiskinan <- data_kemiskinan %>%
  mutate(
    Kode = sprintf(
      "%04d",
      as.integer(as.numeric(`Kode BPS`))
    )
  )


# 13. MENGUBAH NAMA KOLOM IPM

data_ipm <- data_ipm %>%
  rename(
    IPM_2024 = `2024`,
    IPM_2025 = `2025`
  )


# 14. MENGUBAH NAMA KOLOM TPT

data_tpt <- data_tpt %>%
  rename(
    TPT_2024 = `2024`,
    TPT_2025 = `2025`
  )


# 15. MENGUBAH NAMA KOLOM KEMISKINAN

data_kemiskinan <- data_kemiskinan %>%
  rename(
    Kemiskinan_2024 = `2024`,
    Kemiskinan_2025 = `2025`
  )


# 16. MENGGABUNGKAN DATA

data <- data_ipm %>%
  left_join(
    data_tpt %>% select(`Kabupaten/Kota`, Jenis, TPT_2024, TPT_2025),
    by = c("Kabupaten/Kota", "Jenis")
  ) %>%
  left_join(
    data_kemiskinan %>% select(`Kabupaten/Kota`, Jenis, Kemiskinan_2024, Kemiskinan_2025),
    by = c("Kabupaten/Kota", "Jenis")
  ) %>%
  select(Kode, `Kabupaten/Kota`, Jenis,
         IPM_2024, IPM_2025, TPT_2024, TPT_2025,
         Kemiskinan_2024, Kemiskinan_2025) %>%
  mutate(Wilayah = paste(Jenis, `Kabupaten/Kota`))

dim(data)   


# 17. MELIHAT HASIL PENGGABUNGAN

print(data)
View(data)


# 18. MEMERIKSA HASIL PENGGABUNGAN

dim(data)
colSums(is.na(data))


# 19. MENGUBAH DATA MENJADI FORMAT LONG

data_long <- data %>%
  pivot_longer(
    cols = matches("_(2024|2025)$"),
    names_to = c(".value", "Tahun"),
    names_sep = "_"
  )


# 20. STATISTIK DESKRIPTIF

statistik_deskriptif <- data_long %>%
  pivot_longer(
    cols = c(IPM, TPT, Kemiskinan),
    names_to = "Variabel",
    values_to = "Nilai"
  ) %>%
  group_by(Tahun, Variabel) %>%
  summarise(
    Jumlah = sum(!is.na(Nilai)),
    Mean = mean(Nilai, na.rm = TRUE),
    Standar_Deviasi = sd(Nilai, na.rm = TRUE),
    Minimum = min(Nilai, na.rm = TRUE),
    Maksimum = max(Nilai, na.rm = TRUE),
    .groups = "drop"
  )

print(statistik_deskriptif)


# 21. BAR PLOT KEMISKINAN

ggplot(data_long,
       aes(x = reorder(Wilayah, Kemiskinan), y = Kemiskinan, fill = Tahun)) +
  geom_col(position = "dodge") +
  coord_flip() +
  labs(
    title = "Tingkat Kemiskinan Kabupaten/Kota\nJawa Tengah 2024–2025",
    x = NULL,
    y = "Kemiskinan (%)",
    caption = "Sumber: BPS",
    fill = "Tahun"
  ) +
  theme_minimal() +
  theme(plot.title.position = "plot")

ggsave("bar_kemiskinan.png", width = 8, height = 10, dpi = 300, bg = "white")

# 22. MENGGABUNGKAN DATA RESMI PROVINSI

kemiskinan_provinsi <- kemiskinan_provinsi %>%
  filter(!is.na(Tahun)) %>%
  mutate(
    Kode = sprintf(
      "%04d",
      as.integer(as.numeric(`Kode BPS`))
    )
  ) %>%
  filter(Kode == "3300")

tpt_provinsi <- tpt_provinsi %>%
  filter(!is.na(Tahun)) %>%
  mutate(
    Kode = sprintf(
      "%04d",
      as.integer(as.numeric(`Kode BPS`))
    )
  ) %>%
  filter(Kode == "3300")

data_provinsi <- kemiskinan_provinsi %>%
  select(
    Tahun,
    `Kemiskinan Resmi Provinsi (BPS) (%)`
  ) %>%
  rename(
    Kemiskinan = `Kemiskinan Resmi Provinsi (BPS) (%)`
  ) %>%
  left_join(
    tpt_provinsi %>%
      select(
        Tahun,
        `TPT Resmi Provinsi (BPS) (%)`
      ) %>%
      rename(
        TPT = `TPT Resmi Provinsi (BPS) (%)`
      ),
    by = "Tahun"
  ) %>%
  filter(
    Tahun >= 2020,
    Tahun <= 2025
  ) %>%
  arrange(Tahun)


# 23. MELIHAT DATA PROVINSI

print(data_provinsi)
View(data_provinsi)


# 24. MENGUBAH FORMAT DATA PROVINSI

data_provinsi_long <- data_provinsi %>%
  pivot_longer(
    cols = c(Kemiskinan, TPT),
    names_to = "Variabel",
    values_to = "Persentase"
  )


# 25. LINE PLOT

ggplot(
  data_provinsi_long,
  aes(
    x = Tahun,
    y = Persentase,
    color = Variabel,
    group = Variabel
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  scale_x_continuous(
    breaks = 2020:2025
  ) +
  labs(
    title = "Perkembangan Kemiskinan dan TPT Provinsi Jawa Tengah Tahun 2020–2025",
    x = "Tahun",
    y = "Persentase (%)",
    color = "Variabel"
  ) +
  theme_minimal() + labs(title = "Kemiskinan dan TPT Provinsi\nJawa Tengah 2020–2025", caption = "Sumber: BPS")


# 26. SCATTER PLOT IPM DAN KEMISKINAN

ggplot(
  data_long,
  aes(
    x = IPM,
    y = Kemiskinan,
    color = Tahun
  )
) +
  geom_point(size = 3) +
  geom_smooth(
    method = "lm",
    se = FALSE
  ) +
  labs(
    title = "Hubungan IPM dengan Tingkat Kemiskinan Kabupaten/Kota Jawa Tengah",
    x = "Indeks Pembangunan Manusia",
    y = "Kemiskinan (%)",
    color = "Tahun"
  ) +
  theme_minimal() + labs(title = "IPM dan Kemiskinan Kabupaten/Kota\nJawa Tengah 2024–2025", caption = "Sumber: BPS")


# 27. SCATTER PLOT IPM DAN TPT

ggplot(
  data_long,
  aes(
    x = IPM,
    y = TPT,
    color = Tahun
  )
) +
  geom_point(size = 3) +
  geom_smooth(
    method = "lm",
    se = FALSE
  ) +
  labs(
    title = "Hubungan IPM dengan TPT Kabupaten/Kota Jawa Tengah",
    x = "Indeks Pembangunan Manusia",
    y = "Tingkat Pengangguran Terbuka (%)",
    color = "Tahun"
  ) +
  theme_minimal() + labs(title = "IPM dan TPT Kabupaten/Kota\nJawa Tengah 2024–2025", caption = "Sumber: BPS")


# 28. KORELASI TAHUN 2024

data_2024 <- data %>%
  select(
    IPM_2024,
    TPT_2024,
    Kemiskinan_2024
  )

korelasi_2024 <- cor(
  data_2024,
  use = "complete.obs",
  method = "pearson"
)

print(korelasi_2024)


# 29. KORELASI TAHUN 2025

data_2025 <- data %>%
  select(
    IPM_2025,
    TPT_2025,
    Kemiskinan_2025
  )

korelasi_2025 <- cor(
  data_2025,
  use = "complete.obs",
  method = "pearson"
)

print(korelasi_2025)


# 30. REGRESI LINEAR BERGANDA TAHUN 2024

model_2024 <- lm(
  Kemiskinan_2024 ~ IPM_2024 + TPT_2024,
  data = data
)

summary(model_2024)


# 31. REGRESI LINEAR BERGANDA TAHUN 2025

model_2025 <- lm(
  Kemiskinan_2025 ~ IPM_2025 + TPT_2025,
  data = data
)

summary(model_2025)


# 32. DIAGNOSTIK MODEL TAHUN 2024

par(mfrow = c(2, 2))
plot(model_2024)


# 33. DIAGNOSTIK MODEL TAHUN 2025

par(mfrow = c(2, 2))
plot(model_2025)

par(mfrow = c(1, 1))

# 34. UJI ASUMSI REGRESI

# 34a. Normalitas residual (Shapiro-Wilk) 
shapiro_2024 <- shapiro.test(residuals(model_2024))
shapiro_2025 <- shapiro.test(residuals(model_2025))

print(shapiro_2024)
print(shapiro_2025)

# 34b. Homoskedastisitas (Breusch-Pagan) 
bp_2024 <- bptest(model_2024)
bp_2025 <- bptest(model_2025)

print(bp_2024)
print(bp_2025)

# 34c. Multikolinearitas (VIF) 
vif_2024 <- car::vif(model_2024)
vif_2025 <- car::vif(model_2025)

print(vif_2024)
print(vif_2025)


# 35. MENYIMPAN HASIL ANALISIS

write.csv(
  data,
  "Hasil_Gabungan_Data.csv",
  row.names = FALSE
)

write.csv(
  statistik_deskriptif,
  "Hasil_Statistik_Deskriptif.csv",
  row.names = FALSE
)

