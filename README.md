# Project-Visualisasi-Data-dan-Informasi-Kelompok-7

Deskripsi Proyek

  Proyek ini merupakan tugas visualisasi data dan informasi yang mengangkat tema Sustainable Development Goals (SDGs) pada tingkat Provinsi Jawa Tengah. Proyek berfokus pada SDGs 1: Tanpa Kemiskinan (No Poverty), yaitu tujuan untuk mengakhiri kemiskinan dalam segala bentuknya di mana pun. Kemiskinan dipilih sebagai isu utama karena merupakan indikator mendasar kesejahteraan masyarakat dan masih menjadi tantangan pembangunan di berbagai kabupaten/kota di Jawa Tengah.

  Analisis menggunakan data resmi Badan Pusat Statistik (BPS) untuk 35 kabupaten/kota di Jawa Tengah, yang mencakup persentase penduduk miskin (2020-2025), Tingkat Pengangguran Terbuka/TPT (2020-2025), dan Indeks Pembangunan Manusia/IPM (2024-2025). Pengolahan data dilakukan dengan bahasa pemrograman R, meliputi pembersihan dan penggabungan data, statistik deskriptif, visualisasi (bar plot, line plot, dan scatter plot), analisis korelasi, serta regresi linear berganda dengan kemiskinan sebagai variabel respons serta IPM dan TPT sebagai variabel prediktor. Hasil analisis menunjukkan bahwa IPM memiliki hubungan negatif yang signifikan terhadap tingkat kemiskinan, sedangkan TPT tidak berpengaruh signifikan secara statistik. Proyek ini bertujuan memberikan gambaran kondisi kemiskinan di Jawa Tengah serta faktor-faktor yang berkaitan dengannya sebagai dasar informasi untuk pengambilan kebijakan.

Tujuan SDGs yang Dipilih
SDGs 1: Tanpa Kemiskinan (No Poverty).

Anggota Kelompok:
Almass Rahma Shaliha (K1D025054)
Lilyana May Handayani Silaban (K1D025058)
Anysa Fitria Saravova (K1D025059)
Zulhilmy Muhammad Ash Sidqi (K1D025095)
Ulfa Dwi Septiani (K1D025099)

Tahapan Pengerjaan Proyek

Pengerjaan proyek dilakukan melalui beberapa tahapan yang saling berkaitan. Tahap pertama adalah mengumpulkan data dari publikasi dan sumber resmi BPS sesuai dengan variabel yang telah ditentukan. Data yang diperoleh kemudian diperiksa untuk memastikan kesesuaian nama kabupaten/kota, tahun pengamatan, dan format data sebelum digunakan dalam proses analisis.

Tahap berikutnya adalah pengolahan data menggunakan R, yang meliputi pembacaan dataset, penyesuaian format variabel, serta penggabungan data berdasarkan wilayah dan periode pengamatan. Setelah data siap, dilakukan analisis statistik untuk memperoleh gambaran umum mengenai karakteristik masing-masing variabel. Hasil pengolahan tersebut kemudian digunakan dalam pembuatan visualisasi dan analisis hubungan antarvariabel.

Tahap akhir adalah menginterpretasikan hasil analisis dan menyusun seluruh hasil pengerjaan ke dalam bentuk laporan, presentasi, serta infografis. Setiap tahapan dilakukan secara berurutan agar proses pengerjaan dapat terdokumentasi dengan baik dan hasil yang diperoleh sesuai dengan tujuan proyek.

Penjelasan Visualisasi

Proyek ini menghasilkan tiga jenis visualisasi yang digunakan untuk menyajikan data dari sudut pandang yang berbeda. Grouped Horizontal Bar Chart digunakan untuk membandingkan persentase penduduk miskin tahun 2024 dan 2025 pada 35 kabupaten/kota di Jawa Tengah. Line Plot menyajikan perkembangan rata-rata kemiskinan dan Tingkat Pengangguran Terbuka (TPT) Provinsi Jawa Tengah selama periode 2020–2025. Sementara itu, Scatter Plot digunakan untuk menggambarkan hubungan antara Indeks Pembangunan Manusia (IPM) dan persentase penduduk miskin pada tahun 2024 dan 2025.

Struktur Repository

Repository ini terdiri atas folder DATASET yang berisi data penelitian dan folder KODE R yang memuat sintaks pengolahan serta analisis data. Selain itu, tersedia laporan, file presentasi, dan infografis sebagai dokumentasi hasil akhir proyek.

Cara Menjalankan Program

Untuk menjalankan program, pengguna perlu menggunakan R atau RStudio dan memastikan paket yang diperlukan telah terpasang. Selanjutnya, buka sintaks R pada folder KODE R, pastikan lokasi dataset sudah sesuai, kemudian jalankan sintaks secara berurutan. Paket yang digunakan meliputi readxl, dplyr, tidyr, ggplot2, stringr, lmtest, dan car.
