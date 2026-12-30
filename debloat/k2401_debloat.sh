#!/system/bin/sh
# Jalankan di shell headunit K2401:
#   adb -s <IP>:5555 shell < debloat/k2401_debloat.sh
# Hanya menonaktifkan paket yang benar-benar terpasang (aman & bisa dikembalikan dengan restore_k2401.sh).

PKGS="
com.android.dreams.basic
com.android.dreams.phototable
com.android.printspooler
com.android.bips
com.android.printservice.recommendation
com.android.bookmarkprovider
com.android.providers.partnerbookmarks
com.android.emergency
com.android.traceur
com.android.calllogbackup
com.android.wallpaperbackup
com.android.dynsystem
com.android.bluetoothmidiservice
com.android.hotspot2
com.google.android.gmsintegration
com.google.android.feedback
com.google.android.printservice.recommendation
com.softwinner.dragonbox
com.softwinner.agingtest
com.sprd.logmanager
com.sprd.autoslt
com.sprd.validationtools
com.sprd.cameracalibration
com.spreadtrum.sgps
com.sprd.omacp
com.tw.bug.report
"

for p in $PKGS; do
  if pm list packages "$p" | grep -qx "package:$p"; then
    echo "Disabling: $p"
    pm disable-user --user 0 "$p"
  fi
done
echo "Selesai. Gunakan restore_k2401.sh untuk mengembalikan semua."
