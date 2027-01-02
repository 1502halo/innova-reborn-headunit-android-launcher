# Innova Reborn Launcher

Launcher Android untuk headunit mobil (layar landscape, target K2401 Android head unit): tema gelap premium, panel Toyota Innova Reborn
putih 360°, kartu YouTube/Navigasi/Al-Qur'an, widget Al-Qur'an, dock aplikasi headunit, dan panel kontrol.

Launcher ini **tambahan**. Launcher bawaan headunit tidak diubah atau dihapus. Kedua launcher bisa dipakai
bergantian kapan saja.

Diadaptasi dari [hafiz-ridha/headunit-fortuner](https://github.com/hafiz-ridha/headunit-fortuner) (awalnya diuji di UMS512 TS10, Android 10, 1280×720). Layout juga dicek di 1024×600 dan 1920×1080 (240 dpi).

**Cara pasang:** lihat [tutorial singkat dari koneksi ADB](docs/TUTORIAL.md).

## Screenshot

Tampilan Beranda (1280×720) dengan visual **Toyota Innova Reborn putih** 8 sudut 360° yang sudah diganti dari basis awal.

![Beranda](docs/screenshots/beranda-1280x720.png)

| Innova Reborn 360° diputar ke samping | Diputar ke depan-samping |
|---|---|
| ![Mobil 360 samping](docs/screenshots/mobil-360-samping.png) | ![Mobil 360 depan](docs/screenshots/mobil-360-depan.png) |

| Halaman Al-Qur'an | Doa naik kendaraan |
|---|---|
| ![Al-Qur'an](docs/screenshots/alquran.png) | ![Doa naik kendaraan](docs/screenshots/doa-naik-kendaraan.png) |

## Fitur

| Bagian | Isi | Sumber data |
|---|---|---|
| Status bar | Jam & tanggal, Bluetooth, Wi-Fi, sinyal seluler, cuaca, tombol pengaturan | Jam sistem, status perangkat, [Open-Meteo](https://open-meteo.com) |
| Lokasi otomatis | Saat tersambung internet, setelan Lokasi Android dinyalakan bila mati (butuh `pm grant … WRITE_SECURE_SETTINGS` lewat ADB). Cuaca memakai GPS, lalu lokasi jaringan, lalu perkiraan dari IP ([geojs.io](https://www.geojs.io)) | LocationManager, get.geojs.io |
| Sidebar | Beranda, Aplikasi, Pengaturan | – |
| Panel mobil | Innova Reborn putih 360° (berputar mengikuti jari, berhenti saat jari dilepas, kembali ke sudut awal depan-samping setelah 8 detik), kecepatan, status GPS, Trip GPS (tekan lama untuk reset) | 8 sudut (tiap 45°), GPS headunit |
| Panel navigasi | Selama Google Maps/Waze memandu arah, gambar mobil berganti petunjuk belokan. Dengan ADB lokal, peta rute Google Maps yang asli (picture-in-picture) dipasang terkunci tepat di panel dengan tepi gradien sesuai tema (geser diabaikan, ketuk membuka Maps). Tombol di atas peta: minimize (kembali ke petunjuk arah, ada tombol peta untuk menampilkannya lagi) dan close (kembali ke gambar mobil; chip "Navigasi berjalan · Tampilkan" untuk membukanya lagi). Peta disembunyikan otomatis saat Beranda tertutup/kamera mundur dan ditutup setelah navigasi selesai | Notifikasi navigasi, Google Maps PiP |
| Kartu utama | YouTube (aplikasi YouTube; bila belum terpasang, menawarkan Play Store), Navigasi (Maps/Waze/dll.), Al-Qur'an | Aplikasi terpasang |
| Widget Al-Qur'an | Ayat Arab (RTL), transliterasi, terjemahan, ayat sebelum/berikut, putar/jeda, buka mushaf, pilihan tampilan | `assets/quran` (equran.id / Kemenag RI) |
| Halaman Al-Qur'an | 114 surah, 6.236 ayat, murattal per ayat yang lanjut otomatis ke surah berikutnya sampai An-Nas, unduh per surah atau semua | idem, audio dari cdn.equran.id |
| Murattal offline | Audio diunduh ke `Android/data/id.headunit.innovareborn/files/murattal` (±1,5–2 GB untuk semua). Unduh otomatis di Wi-Fi rumah; bisa dijeda/dihapus di Pengaturan | cdn.equran.id |
| Doa naik kendaraan | Saat headunit menyala (boot, atau layar menyala lagi setelah mati ≥1 menit): overlay doa QS. Az-Zukhruf 13–14 + audio di speaker (volume minimal 80% + penguatan 6 dB), tanpa internet; overlay disembunyikan selama kamera mundur tampil | `assets/doa` |
| Dock | Musik, Bluetooth, Radio, File Manager, Equalizer, Car Link (di bawah widget Al-Qur'an) | Aplikasi headunit TW & NWD/K2401 |
| Panel kontrol | Pengaturan kendaraan (CarSetting / `com.nwd.mycar` / `com.nwd.can.setting` / `com.android.car.setting`), volume | AudioManager |

## Keterbatasan (jujur)

- **Kecepatan dan trip berasal dari GPS, bukan dari kendaraan.** Trip dihitung hanya selama launcher
  berjalan di depan. BBM dan posisi transmisi tidak ditampilkan karena datanya tidak tersedia.
- **Cuaca** butuh lokasi dan internet. Tanpa keduanya tertulis "Menunggu lokasi" atau "Cuaca offline",
  bukan angka contoh.
- **Ayat panjang di widget Beranda** ditampilkan sebanyak yang muat: transliterasi disembunyikan dulu, lalu
  terjemahan dipotong rapi dengan "…". Ketuk ayat untuk membaca lengkap di halaman Al-Qur'an.
- **Murattal** surah yang belum diunduh masih di-stream (butuh internet). Unduh otomatis tidak berjalan di
  hotspot HP (jaringan berbayar); tombol "Unduh semua" tetap bisa dipakai di jaringan apa pun.
- **Audio doa** adalah tilawah QS. Az-Zukhruf 43:13–14 oleh Misyari Rasyid Al-Afasi. Ayat 13 diputar mulai
  detik 13,08 (awal "subḥānal-lażī", diukur dari analisis audio) sehingga "wa taqūlū" tidak ikut, lalu ayat 14
  menyambung tanpa jeda.
- **Pemicu doa** = headunit restart, atau layar/ACC menyala setelah headunit tidur minimal 1 menit. Riwayat
  pemicu tampil di **Pengaturan › Doa perjalanan** untuk memeriksa apakah doa terpicu.
- **Overlay doa** butuh izin "tampil di atas aplikasi lain" (sudah diberikan lewat ADB; bisa juga lewat
  Pengaturan). Tanpa izin itu doa hanya diputar dan teksnya tampil di notifikasi.
- **Car Link**: jika belum ada aplikasinya (Zlink/EasyConnection/Carbit/AutoKit) atau sudah dinonaktifkan lewat
  debloat, pintasannya redup dan menjelaskan hal itu. **Equalizer** dan **DSP** membuka `com.tw.eq` atau fallback NWD `com.nwd.audioset`.
- **Tombol setir** baru mengendalikan murattal saat murattal diputar. Saat dijeda atau dihentikan,
  kendali kembali ke musik/radio bawaan.

## Build

Butuh JDK 17 (disarankan) dan Android SDK (`build-tools/34.0.0` + `platforms/android-34`). Gradle tidak diperlukan.
Script mencari JDK di `%LOCALAPPDATA%\Programs\jdk-17*` dan SDK di `%LOCALAPPDATA%\Android\Sdk`; bisa
diganti lewat variabel `JAVA_HOME` dan `ANDROID_HOME`.

> *Catatan Linux/JDK 21:* Jika `d8` di `build-tools/34.0.0` mengalami error NPE pada inner class, gunakan `d8` dari `build-tools/35.0.0`.

Jalankan di Git Bash:

```bash
./build.sh
```

APK: `build/InnovaRebornLauncher-1.0.0.apk` (±2,2 MB). Build pertama membuat kunci tanda tangan di `keystore/`.
**Simpan folder itu**: update berikutnya harus ditandatangani dengan kunci yang sama.

Pasang ke headunit lewat ADB (ubah `DEVICE` ke IP headunit K2401 Anda):

```bash
DEVICE=<IP_HEADUNIT>:5555 ./build.sh install
```

Setelah memasang launcher apa pun, Android bisa menanyakan ulang launcher default saat tombol Home ditekan.
Untuk kembali ke launcher bawaan, pilih launcher asli dari dialog Home atau lewat **Pengaturan › Buka launcher bawaan**.

## Pengaturan izin & ADB (sekali, lewat ADB)

Jalankan izin berikut agar doa perjalanan, panel navigasi, Google Maps PiP, dan lokasi otomatis berfungsi:

```bash
adb -s <IP_HEADUNIT>:5555 shell appops set id.headunit.innovareborn SYSTEM_ALERT_WINDOW allow
adb -s <IP_HEADUNIT>:5555 shell appops set id.headunit.innovareborn GET_USAGE_STATS allow
adb -s <IP_HEADUNIT>:5555 shell pm grant id.headunit.innovareborn android.permission.WRITE_SECURE_SETTINGS
adb -s <IP_HEADUNIT>:5555 shell cmd package set-home-activity id.headunit.innovareborn/.LauncherActivity
adb -s <IP_HEADUNIT>:5555 shell cmd notification allow_listener id.headunit.innovareborn/id.headunit.innovareborn.NavNotificationListener
adb -s <IP_HEADUNIT>:5555 shell appops set com.google.android.apps.maps PICTURE_IN_PICTURE allow
```

*(Khusus headunit platform TW yang memiliki `/sdcard/.Tcfg/sleepKillPackage.cfg`, tambahkan juga:)*

```bash
adb -s <IP_HEADUNIT>:5555 shell "echo id.headunit.innovareborn > /sdcard/.Tcfg/sleepKillPackage.cfg"
```

- `sleepKillPackage.cfg`: launcher tidak dimatikan saat OFF (satu nama paket per baris).
- `SYSTEM_ALERT_WINDOW`: overlay doa tampil di atas aplikasi lain, dan launcher boleh kembali ke depan.
- `GET_USAGE_STATS`: mengenali launcher bawaan yang muncul sendiri setelah menyala — **Dofun** (`com.dofun.variety`,
  bila Innova Reborn Launcher menjadi default Home) dan **NWD** (`com.android.launcher`, tetap aktif walau firmware
  mereset default Home saat reboot). Juga mendeteksi kamera mundur/samping (`com.tw.reverse`, `com.tw.rightview`,
  `com.baony.tw360`, dan **`com.nwd.backcar`**) agar tidak pernah ditimpa atau disela oleh launcher/doa.
- `WRITE_SECURE_SETTINGS`: menyalakan Lokasi otomatis saat tersambung internet.
- `allow_listener`: membaca panduan arah Google Maps/Waze untuk panel navigasi di Beranda.
- `PICTURE_IN_PICTURE`: Google Maps boleh tampil sebagai jendela kecil; launcher memindahkannya ke panel mobil.
  Pemindahan memakai ADB lokal (port 5555 harus terbuka): sekali saja buka **Pengaturan › Navigasi › ADB lokal
  untuk peta › Hubungkan**, centang *Always allow*, lalu **Allow**. Tanpa ADB lokal panel tetap menampilkan
  petunjuk teks.

Launcher menjalankan layanan siaga kecil (notifikasi "Innova Reborn Launcher siaga", prioritas minimum) agar pendengar
"headunit menyala" selalu aktif.

### Dukungan Paket NWD / K2401

`AppLauncherRepository` dan `<queries>` di `AndroidManifest.xml` sudah menyertakan fallback otomatis untuk paket bawaan **K2401 (platform NWD)** jika paket TW tidak ditemukan:

| Pintasan / Fungsi | Fallback NWD / K2401 |
|---|---|
| Musik | `com.nwd.android.music.ui` |
| Bluetooth | `com.nwd.bt.music`, `com.nwd.android.phone` |
| Radio | `com.nwd.radio` |
| File Manager | `com.nwd.filemanager` |
| Equalizer / DSP | `com.nwd.audioset` |
| Pengaturan Kendaraan | `com.nwd.mycar`, `com.nwd.can.setting`, `com.android.car.setting` |
| Kamera Mundur (`CarCamera`) | `com.nwd.backcar` |
| Launcher Bawaan (`HomeGuard`) | `com.android.launcher` |

## Berpindah launcher

- **Membuka Innova Reborn Launcher tanpa menjadikannya default:** buka ikon *Innova Reborn Launcher* dari daftar
  aplikasi launcher bawaan (Dofun / NWD).
- **Menjadikannya default:** di Innova Reborn Launcher buka **Pengaturan › Jadikan launcher utama › Pilih**, lalu
  pilih Innova Reborn Launcher.
- **Kembali ke launcher bawaan:** **Pengaturan › Buka launcher bawaan**. Untuk mengubah default lagi, pakai
  *Jadikan launcher utama* lalu pilih launcher bawaan.

## Struktur

```
AndroidManifest.xml        HOME + LAUNCHER, izin, <queries>, layanan murattal
build.sh                   aapt2 → javac → d8 → zipalign → apksigner
res/drawable/ic_*.xml      ikon vektor (dibuat oleh tools/gen_icons.mjs)
assets/img/car360/         8 gambar Innova Reborn 360° (dibuat oleh tools/car360)
assets/quran/              teks Al-Qur'an (dibuat oleh tools/build_quran.mjs)
assets/fonts/              Noto Naskh Arabic (Google Fonts, SIL OFL 1.1) untuk teks Arab
assets/doa/                teks & audio doa naik kendaraan (dibuat oleh tools/build_doa.mjs)
src/id/headunit/innovareborn/
  LauncherActivity         susunan halaman, lifecycle, receiver status, izin
  HomeDashboard            halaman Beranda
  TopStatusBar, NavigationSidebar, VehiclePanel, AppShortcutCard,
  QuranWidget, BottomAppDock, VehicleControlBar   komponen Beranda
  AppsPage, SettingsPage, QuranPage               halaman lain
  AppLauncherRepository    kandidat aplikasi, intent, fallback, pesan "tidak terpasang"
  QuranRepository, QuranPlayer, QuranAudioService data, audio, foreground service + MediaSession
  QuranAudioStore, QuranDownloadService           murattal offline (lokasi file, unduhan latar)
  InnovaRebornApp, DoaTrigger, BootReceiver, DoaService  pemicu saat headunit menyala, overlay + audio doa
  LocationTracker, WeatherRepository              GPS dan cuaca
  Ui, Icons, Prefs         tema/skala, ikon & ornamen yang digambar, preferensi
```

Semua ukuran ditulis untuk layar acuan 1280×680, lalu diskalakan ke ukuran jendela sebenarnya. UI
dibangun ulang otomatis bila ukuran layar berubah.

## Data Al-Qur'an

`node tools/build_quran.mjs` mengunduh ulang 114 surah dari API equran.id v2, lalu memeriksa nomor dan
urutan ayat serta total 6.236 ayat. Teks Arab, Latin, dan terjemahan disimpan apa adanya, tanpa diubah.

Teks Arab ditampilkan dengan Noto Naskh Arabic versi terbaru dari repositori Google Fonts (lisensi di
`assets/fonts/OFL-NotoNaskhArabic.txt`). Font bawaan Android 10 belum punya tanda waqaf U+08D6 (muncul 562 kali),
sehingga tanda itu tampil sebagai kotak. `node tools/check_font.mjs` memastikan font mencakup semua
karakter yang dipakai teks Al-Qur'an.

## Mobil 360°

Panel mobil saat ini memakai **8 gambar WebP transparan** (tiap 45°, total ±261 KB): 6 sudut dipotong langsung dari lembar tampak pemilik + 2 sudut belakang serong kanan/kiri
Toyota Innova Reborn putih berdasarkan gambar referensi pemilik (`assets/img/car360/car_00.webp` s/d `car_07.webp`).
Sudut awal tampilan adalah `car_05.webp` (tampak depan serong kanan, `DEFAULT_ANGLE = 225f`).

Jika Anda memiliki file model 3D `.glb` Toyota Innova Reborn dan ingin menggantinya ke 72 frame halus (tiap 5°):

```bash
node tools/car360/server.mjs "path/ke/toyota_innova_reborn.glb"
```

Lalu buka `http://127.0.0.1:8768/?mode=sheet` di browser untuk pratinjau 8 sudut, dan
`http://127.0.0.1:8768/?mode=full&n=72&q=0.85&exp=0.85&paint=%23eeede9&wheel=%234b4f55&w=900&h=520&fill=0.9`
untuk menulis ulang `assets/img/car360/`.

## Debloat headunit K2401

Panduan lengkap aplikasi yang aman dinonaktifkan, opsional, dan wajib (tidak boleh dihapus) untuk **headunit Android K2401** ada di [debloat/README.md](debloat/README.md).

Ringkasan skrip K2401 (semua menggunakan `pm disable-user --user 0`, **bukan** uninstall permanen):
- `debloat/k2401_tier1.txt`: daftar paket yang dinonaktifkan (bloatware Android, `com.sprd.logmanager`, `com.tw.bug.report`, `com.google.android.googlequicksearchbox`, ZLink/TLink, OTA/FOTA vendor, dan opsi penggantian Chrome dengan Chromux).
- `debloat/k2401_debloat.sh`: menonaktifkan daftar statis, mendeteksi dinamis ZLink/TLink & OTA/FOTA vendor (melewati paket inti Android/Google), mematikan `com.android.chrome` **hanya jika** Chromux (`com.app.chromux`) sudah terpasang, mencatat log ke `/sdcard/debloat_k2401_disabled.log`, dan menampilkan `pm list packages -3` untuk dicek manual.
- `debloat/restore_k2401.sh`: mengaktifkan kembali seluruh paket dari log dan daftar statis.

```bash
# Jalankan debloat aman di headunit K2401
adb -s <IP_HEADUNIT>:5555 shell < debloat/k2401_debloat.sh

# Mengembalikan semua perubahan
adb -s <IP_HEADUNIT>:5555 shell < debloat/restore_k2401.sh
```
