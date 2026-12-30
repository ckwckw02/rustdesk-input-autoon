# RustDesk Input Auto-On

KernelSU-Next / KernelSU / Magisk 模組：每次開機自動重新開啟 **RustDesk Input**
無障礙服務（accessibility service）同佢嘅捷徑開關。

KSU-Next / KernelSU / Magisk module that re-enables the **RustDesk Input**
accessibility service and its shortcut on every boot. Useful on ROMs that
strip sideloaded accessibility services after reboot.

## 做啲乜 / What it does

On `service.sh` (after `sys.boot_completed`) and again on
`boot-completed.sh`, it idempotently appends
`com.carriez.flutter_hbb/com.carriez.flutter_hbb.InputService` to:

| Toggle in system Settings | Settings.Secure key |
|---|---|
| Use RustDesk Input | `enabled_accessibility_services` + `accessibility_enabled=1` |
| RustDesk Input shortcut (hardware) | `accessibility_shortcut_target_service` + `accessibility_shortcut_enabled=1` |
| RustDesk Input shortcut (QS tile, Android 15+) | `accessibility_qs_targets` |

- 只係 **附加** 自己，唔覆蓋其他 App 已有嘅 accessibility 服務 / Only appends; never overwrites other entries.
- RustDesk 冇裝就自動 skip / Skips when RustDesk is not installed.
- Log: `/data/adb/rustdesk-input-autoon.log`

## 安裝 / Install

1. Download `rustdesk-input-autoon-v1.0.zip` from [Releases](../../releases)
2. KernelSU-Next Manager → Modules → Install from storage → reboot
3. (Optional) Open the module's **Action** button to re-apply instantly and
   verify state, including `dumpsys accessibility` binding status.

## 构建 / Build

The module is just these files zipped at the archive root (LF endings);
KSU-Next's ksud ships its own installer, so no `META-INF/` is required:

```
module.prop  apply.sh  service.sh  boot-completed.sh  action.sh  uninstall.sh
```

`zip -j rustdesk-input-autoon-v1.0.zip module.prop apply.sh service.sh boot-completed.sh action.sh uninstall.sh`

## 注意 / Caveats

- Some OEM ROMs restrict root writes to `Settings.Secure`; check the log for
  `cmd: Error` lines if the toggles do not flip.
- Screen capture consent (media projection) is still required by Android per
  session — no module can bypass that legitimately.

MIT
