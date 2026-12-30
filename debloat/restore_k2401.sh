#!/system/bin/sh
# Mengaktifkan kembali paket yang dinonaktifkan oleh k2401_debloat.sh:
#   adb -s <IP>:5555 shell < debloat/restore_k2401.sh

LOG="/sdcard/debloat_k2401_disabled.log"

enable_pkg() {
  pkg="$1"
  if pm list packages "$pkg" | grep -qx "package:$pkg"; then
    echo "Enabling: $pkg"
    pm enable "$pkg"
  fi
}

if [ -f "$LOG" ]; then
  echo "=== Mengembalikan paket dari $LOG ==="
  for p in $(sort -u "$LOG"); do
    enable_pkg "$p"
  done
fi

echo "=== Memastikan paket daftar statis aktif kembali ==="
PKGS="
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
com.android.chrome
"
for p in $PKGS; do
  enable_pkg "$p"
done
echo "Selesai mengembalikan paket."
