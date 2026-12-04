# Concurrent-mode source change

**Prepared:** 2026-12-04  
**Source tree:** `rtl8852au-1.18.0`  
**Target adapter:** TP-Link Archer TX20U Plus New / RTL8852AU (USB ID `2357:013f`)

## Change

The source Makefile's default is changed from:

```make
CONFIG_CONCURRENT_MODE = n
```

to:

```make
CONFIG_CONCURRENT_MODE = y
```

The complete one-line change is supplied as [`patches/0001-enable-concurrent-mode.patch`](patches/0001-enable-concurrent-mode.patch).

## Why this setting matters

Source inspection found that `include/drv_conf.h` selects `CONFIG_IFACE_NUMBER=2` when `CONFIG_CONCURRENT_MODE` is enabled, and `CONFIG_IFACE_NUMBER=1` otherwise. The USB initialization path in `os_dep/linux/usb_intf.c` calls `rtw_drv_add_vir_ifaces()` in the concurrent-mode build. The virtual-interface creation code in `os_dep/linux/os_intfs.c` limits the additional interfaces according to `CONFIG_IFACE_NUMBER - 1`.

This is the driver's source-level design for one primary interface plus one virtual interface. It explains why enabling the option is the relevant configuration change; it does not by itself prove that the adapter will operate both interfaces reliably at runtime.

## Apply the patch

From the root of a clean `rtl8852au-1.18.0` source tree:

```bash
patch -p1 < patches/0001-enable-concurrent-mode.patch
```

Before applying it, check that the Makefile still contains the expected default line. Do not apply the patch a second time after the setting has already been changed.

## Validation status

As of 2026-12-04, this is a **source configuration change and source-code review only**. The changed Makefile has not yet been used for a new build or hardware test. The existing project status records the earlier concurrent-mode build and module-load evidence; that earlier evidence must not be confused with validation of this new default-setting patch.

A future validation should separately record the build result, the runtime `iw list` interface combinations, and a controlled two-interface test. Monitor-mode stability and packet injection remain separate claims requiring their own evidence.
