#!/system/bin/sh
# Second pass after ACTION_BOOT_COMPLETED (covers user unlock / OEM stripping)
MODDIR=${0%/*}
sh "$MODDIR/apply.sh"
