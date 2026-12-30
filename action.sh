#!/system/bin/sh
MODDIR=${0%/*}
echo "== Applying =="
sh "$MODDIR/apply.sh"
echo
echo "== Current state =="
echo "enabled_accessibility_services: $(settings get secure enabled_accessibility_services)"
echo "accessibility_enabled:          $(settings get secure accessibility_enabled)"
echo "shortcut_target_service:        $(settings get secure accessibility_shortcut_target_service)"
echo "shortcut_enabled:               $(settings get secure accessibility_shortcut_enabled)"
echo "qs_targets (A15+):              $(settings get secure accessibility_qs_targets)"
echo
echo "== Service bound? (dumpsys accessibility) =="
dumpsys accessibility | grep flutter_hbb
exit 0
