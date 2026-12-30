#!/system/bin/sh
# RustDesk Input Auto-On - core logic, run by service.sh / boot-completed.sh / action.sh
COMPONENT="com.carriez.flutter_hbb/com.carriez.flutter_hbb.InputService"
PKG="com.carriez.flutter_hbb"
LOG="/data/adb/rustdesk-input-autoon.log"

log() { echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$LOG"; }

# Don't touch anything if RustDesk is not installed
pm path "$PKG" >/dev/null 2>&1 || { log "skip: rustdesk not installed"; exit 0; }

add_target() {
    key="$1"
    cur="$(settings get secure "$key")"
    case "$cur" in
        ""|null)  new="$COMPONENT" ;;
        *"$COMPONENT"*) new="$cur" ;;
        *)        new="$cur:$COMPONENT" ;;
    esac
    if [ "$new" != "$cur" ]; then
        settings put secure "$key" "$new"
        log "$key: [$cur] -> [$new]"
    else
        log "$key: already on"
    fi
}

# 1) "Use RustDesk Input" toggle
add_target enabled_accessibility_services
settings put secure accessibility_enabled 1

# 2) "RustDesk Input shortcut" row
#    hardware shortcut (double-press volume / triple-press power)
add_target accessibility_shortcut_target_service
settings put secure accessibility_shortcut_enabled 1
#    Android 15+ Quick Settings tile shortcut
add_target accessibility_qs_targets

log "verify: enabled=[$(settings get secure enabled_accessibility_services)]"
