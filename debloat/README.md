# Debloat Headunit K2401 (Android Head Unit / NWD Platform)

Panduan dan skrip debloat untuk **headunit Android K2401** (keluarga NWD K2401/K2501) sebelum/sesudah memasang **Innova Reborn Launcher**.

> **Prinsip aman:** Semua aplikasi hanya **dinonaktifkan** (`pm disable-user --user 0`), **BUKAN di-uninstall**, agar bisa dikembalikan 100% kapan saja dengan `pm enable`.

## File di folder ini

- `k2401_tier1.txt`: daftar paket umum Android & alat tes pabrik yang aman dinonaktifkan (skrip hanya memproses paket yang benar-benar terpasang di unit Anda).
- `k2401_debloat.sh`: membuat backup daftar paket lalu menonaktifkan paket Tier 1 yang ditemukan di K2401.
- `restore_k2401.sh`: mengaktifkan kembali semua paket di `k2401_tier1.txt`.
- `debloat_list.txt`, `tier1.txt`, `restore_tier1.sh`, `backup/`: arsip catatan debloat referensi awal (headunit UMS512/TS10 dari repo asal).

## Langkah 1: Backup daftar paket K2401 Anda

Karena varian firmware K2401 berbeda-beda antar vendor, **selalu backup daftar paket asli terlebih dahulu**:

```bash
adb connect <IP_HEADUNIT>:5555
adb shell pm list packages -f > debloat/k2401_packages_all.txt
adb shell pm list packages -3 > debloat/k2401_packages_3rdparty.txt
adb shell pm list packages -d > debloat/k2401_packages_disabled_before.txt
```

## Kategori Aplikasi K2401

### 1. Aman Dinonaktifkan / Dihapus (Tier 1 — Bloatware & Tes Pabrik)

Tidak memengaruhi fungsi mobil, audio, Bluetooth, radio, GPS, maupun kamera mundur:

| Paket | Fungsi |
|---|---|
| `com.android.dreams.basic` | Screensaver bawaan Android |
| `com.android.dreams.phototable` | Screensaver foto |
| `com.android.printspooler` | Layanan cetak (print) |
| `com.android.bips` | Layanan cetak bawaan |
| `com.android.printservice.recommendation` | Rekomendasi layanan cetak |
| `com.android.bookmarkprovider` | Bookmark browser lama |
| `com.android.providers.partnerbookmarks` | Bookmark partner |
| `com.android.emergency` | Info darurat (fitur ponsel) |
| `com.android.traceur` | System tracing (developer) |
| `com.android.calllogbackup` | Backup log panggilan |
| `com.android.wallpaperbackup` | Backup wallpaper |
| `com.android.dynsystem` | Instalasi GSI dinamis |
| `com.android.bluetoothmidiservice` | MIDI via Bluetooth |
| `com.android.hotspot2` | Login Passpoint Wi-Fi |
| `com.google.android.gmsintegration` | Sampel integrasi GMS |
| `com.google.android.feedback` | Pelapor error ke Google |
| `com.google.android.printservice.recommendation` | Rekomendasi printer Google |
| Aplikasi tes pabrik / log vendor (jika ada) | Contoh: `com.sprd.logmanager`, `com.sprd.autoslt`, `com.sprd.validationtools`, `com.softwinner.dragonbox`, `com.softwinner.agingtest` |
| Aplikasi pihak ketiga bawaan yang tidak dipakai | Misalnya demo game/browser/store lokal bawaan vendor yang muncul di `pm list packages -3` |

### 2. Opsional (Tier 2 — Hemat RAM, Ada Efek Samping)

Nonaktifkan hanya jika Anda yakin tidak memakainya:

| Paket | Hemat / Efek Samping |
|---|---|
| `com.google.android.googlequicksearchbox` | Hemat RAM besar (~150–250 MB). Efek: tombol mic Google / "Ok Google" tidak jalan |
| `com.android.chrome` | Hemat RAM (~100–150 MB). Efek: browser Chrome nonaktif (Android System WebView tetap jalan) |
| `com.google.android.youtube` | Hanya jika memakai klien YouTube alternatif atau tidak menonton YouTube |
| `com.android.vending` (Play Store) | **Jangan dinonaktifkan** jika masih ingin install/update aplikasi lewat Play Store |
| Aplikasi OTA/FOTA vendor (`*fota*`, `*ota*`) | Efek: tidak ada notifikasi update firmware otomatis |
| `com.nwd.tpms` (jika **tidak** memakai sensor TPMS) | Efek: fitur monitoring tekanan ban tidak tersedia |
| `com.zjinnova.zlink` / ZLink / TLink (jika **tidak** memakai CarPlay/Android Auto) | Efek: Apple CarPlay / Android Auto nirkabel/kabel tidak jalan |

### 3. WAJIB — JANGAN Dihapus atau Dinonaktifkan!

Menghapus/menonaktifkan paket di bawah dapat membuat **bootloop, layar hitam, kamera mundur mati, suara hilang, atau tombol setir mati**:

#### Inti Hardware & Sistem K2401 / NWD
- **`com.nwd.*` inti**: layanan MCU/CAN-bus, kontrol kendaraan, pengaturan mobil, radio (`com.nwd.radio`), musik (`com.nwd.android.music.ui`), telepon Bluetooth (`com.nwd.android.phone`), pengaturan DSP/EQ, kamera mundur/360, serta kontrol tombol setir (SWC).
  > *Catatan:* Di K2401, jangan nonaktifkan paket `com.nwd.*` kecuali Anda 100% yakin itu hanya aplikasi opsional yang tidak Anda pakai (mis. `com.nwd.tpms` tanpa hardware TPMS).
- **`com.tw.*` / `com.ts.*` / `com.xy.*`** (jika terpasang di varian firmware Anda): layanan MCU, audio, kamera, dan tombol fisik headunit.
- **Launcher bawaan headunit** (mis. `com.launcher`, `com.dofun.*`, dll.): **biarkan tetap aktif** sebagai cadangan jika Innova Reborn Launcher error atau saat Anda ingin kembali ke tampilan asli.

#### Inti Sistem Android & Koneksi
- `android` (Android System)
- `com.android.systemui` (status bar, navigasi, volume overlay)
- `com.android.settings` (Pengaturan sistem & Wi-Fi/Bluetooth)
- `com.android.providers.*` (settings, media, contacts, downloads, calendar)
- `com.android.bluetooth` (stack Bluetooth inti)
- `com.android.phone` / `com.android.server.telecom` (layanan audio panggilan)
- `com.android.packageinstaller` / `com.google.android.packageinstaller` (memasang APK)
- `com.android.permissioncontroller` (dialog izin aplikasi)
- `com.android.inputmethod.*` / `com.google.android.inputmethod.latin` (keyboard layar — jangan hapus sebelum pasang keyboard pengganti)
- `com.google.android.webview` (dipakai banyak aplikasi & login)
- `com.google.android.gms` & `com.google.android.gsf` (Google Play Services — wajib untuk Google Maps, YouTube, login Google)

## Langkah 2: Jalankan debloat aman

```bash
adb connect <IP_HEADUNIT>:5555
adb -s <IP_HEADUNIT>:5555 shell < debloat/k2401_debloat.sh
```

## Mengembalikan semua perubahan

```bash
adb -s <IP_HEADUNIT>:5555 shell < debloat/restore_k2401.sh
```
