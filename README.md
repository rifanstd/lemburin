# Lemburin 👷‍♂️📅

**Aplikasi Catatan Lembur & Shift Kerja untuk Pekerja Indonesia.**

Lemburin adalah aplikasi produktivitas *mobile* yang dirancang khusus untuk pekerja *blue-collar* (pabrik, gudang, medis, retail) di Indonesia. Aplikasi ini membantu pekerja melacak jadwal shift mereka, mencatat jam lembur, dan mengestimasi pendapatan tambahan secara transparan dan akurat.

> **Status:** 🚧 In Development (Pre-Alpha)

## 📱 Fitur Utama (Planned MVP)

* **📅 Manajemen Shift:** Kalender interaktif untuk mencatat pola shift (Pagi, Siang, Malam, Libur) dengan kode warna intuitif.
* **⏱️ Pencatatan Lembur:** Input durasi lembur harian dengan mudah.
* **💰 Kalkulator Estimasi Gaji:** Menghitung estimasi pendapatan lembur berdasarkan *rate* per jam yang diinput pengguna.
* **🔒 Local-First:** Semua data disimpan secara lokal di perangkat pengguna. Aman, privat, dan berfungsi 100% tanpa koneksi internet (Offline).
* **📄 Laporan (Coming Soon):** Rekap bulanan dan fitur ekspor ke PDF/Excel untuk bukti pegangan pekerja.

## 🛠️ Tech Stack

* **Framework:** Flutter (Dart)
* **Architecture:** Clean Architecture / Feature-First (TBD)
* **State Management:** Bloc / Provider (TBD)
* **Local Database:** Drift (SQLite) / Hive (NoSQL) (TBD)
* **UI/UX:** Material Design 3

## 🚀 Getting Started

Ikuti langkah ini untuk menjalankan project di local machine:

1.  **Clone repository ini:**
    ```bash
    git clone [https://github.com/username/lemburin.git](https://github.com/username/lemburin.git)
    ```

2.  **Masuk ke direktori project:**
    ```bash
    cd lemburin
    ```

3.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

4.  **Jalankan aplikasi:**
    ```bash
    flutter run
    ```

## 🗺️ Roadmap Pengembangan

### Phase 1: Foundation (Current)
- [x] Project Setup & Configuration
- [ ] Implementasi Struktur Folder (Clean Architecture)
- [ ] Setup Local Database (Schema Creation)
- [ ] Setup Routing & Navigation

### Phase 2: Core Features
- [ ] Fitur Master Shift (CRUD Jenis Shift & Warna)
- [ ] UI Kalender & Logic Render Warna
- [ ] Input Data Harian (Shift + Lembur)

### Phase 3: Calculation & Polish
- [ ] Logic Kalkulator Estimasi Gaji
- [ ] Dashboard Summary (Home)
- [ ] Fitur Export PDF (Basic)

## 👨‍💻 Author

Developed by **Rifan Setiadi** ([id.rifansetiadi](https://rifansetiadi.id))

---
*Project ini dibuat dengan tujuan membantu pekerja lapangan mendapatkan transparansi atas jerih payah mereka.*