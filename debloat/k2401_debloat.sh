#!/system/bin/sh
# Jalankan di shell headunit K2401:
#   adb -s <IP>:5555 shell < debloat/k2401_debloat.sh
#
# Semua paket hanya dinonaktifkan (`pm disable-user --user 0`), BUKAN di-uninstall.
# Daftar paket yang benar-benar dimatikan dicatat ke /sdcard/debloat_k2401_disabled.log
# agar restore_k2401.sh bisa mengembalikan semuanya.

LOG="/sdcard/debloat_k2401_disabled.log"
: > "$LOG"

disable_pkg() {
  pkg="$1"
  if pm list packages "$pkg" | grep -qx "package:$pkg"; then
    echo "Disabling: $pkg"
    if pm disable-user --user 0 "$pkg"; then
      echo "$pkg" >> "$LOG"
    fi
  fi
}

echo "=== [1/5] Bloatware Android, log, dan Google Search ==="
STATIC_PKGS="
com.android.dreams.phototable
com.android.printspooler
com.android.bips
com.android.printservice.recommendation
com.android.bookmarkprovider
com.android.providers.partnerbookmarks
com.android.calllogbackup
com.google.android.feedback
com.google.android.printservice.recommendation
com.sprd.logmanager
com.tw.bug.report
com.google.android.googlequicksearchbox
"
for p in $STATIC_PKGS; do
  disable_pkg "$p"
done

echo "=== [2/5] ZLink / TLink ==="
for p in $(pm list packages | cut -d: -f2 | grep -iE 'zlink|tlink'); do
  case "$p" in
    id.headunit.innovareborn) ;;
    *) disable_pkg "$p" ;;
  esac
done

echo "=== [3/5] OTA / FOTA vendor ==="
for p in $(pm list packages | cut -d: -f2 | grep -iE 'fota|(^|[._])ota([._]|$)'); do
  case "$p" in
    android|com.android.*|com.google.android.gms|com.google.android.gsf|com.android.vending|id.headunit.innovareborn)
      echo "Skipping core/protected: $p"
      ;;
    *)
      disable_pkg "$p"
      ;;
  esac
done

echo "=== [4/5] Cek Chromux sebelum mematikan Chrome ==="
if pm list packages com.app.chromux | grep -qx "package:com.app.chromux"; then
  echo "Chromux (com.app.chromux) terdeteksi. Menonaktifkan Chrome..."
  disable_pkg "com.android.chrome"
else
  echo "Chromux (com.app.chromux) belum terpasang. Chrome TIDAK dimatikan dulu."
  echo "Pasang Chromux dari Play Store dulu, lalu jalankan skrip ini lagi."
fi

echo "=== [5/5] Daftar aplikasi pihak ketiga (-3) untuk dicek manual ==="
echo "Catatan: tidak dimatikan otomatis agar aplikasi penting (Maps, YouTube, Spotify, Launcher) tidak ikut mati."
pm list packages -3 | sort
echo ""
echo "Untuk mematikan aplikasi demo/store yang tidak dipakai:"
echo "  pm disable-user --user 0 <nama.paket>"
echo ""
echo "Selesai. Log tersimpan di $LOG"
echo "Untuk mengembalikan semua: adb -s <IP>:5555 shell < debloat/restore_k2401.sh"
