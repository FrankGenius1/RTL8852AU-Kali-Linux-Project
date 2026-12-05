# Concurrent-mode source change

**Prepared:** 2026-12-04  
**Applied to repository Makefile:** 2026-12-05  
**Source tree:** `rtl8852au-1.18.0`  
**Target adapter:** TP-Link Archer TX20U Plus New / RTL8852AU (USB ID `2357:013f`)

## Change

The repository's top-level source Makefile now defaults to:

```make
CONFIG_CONCURRENT_MODE = y
```

The one-line change from the original default is preserved as
[`patches/0001-enable-concurrent-mode.patch`](patches/0001-enable-concurrent-mode.patch).
It changes:

```make
CONFIG_CONCURRENT_MODE = n
```

to:

```make
CONFIG_CONCURRENT_MODE = y
```

The patch is intended for a clean source tree that still has the original `n` setting. It is already reflected in this repository's top-level `Makefile`; do not apply it a second time to this working tree.

## Why this setting matters

Source inspection found that `include/drv_conf.h` selects `CONFIG_IFACE_NUMBER=2` when `CONFIG_CONCURRENT_MODE` is enabled, and `CONFIG_IFACE_NUMBER=1` otherwise. The USB initialization path in `os_dep/linux/usb_intf.c` calls `rtw_drv_add_vir_ifaces()` in the concurrent-mode build. The virtual-interface creation code in `os_dep/linux/os_intfs.c` limits the additional interfaces according to `CONFIG_IFACE_NUMBER - 1`.

This is the driver's source-level design for one primary interface plus one virtual interface. It explains why enabling the option is the relevant configuration change; it does not by itself prove that the adapter will operate both interfaces reliably at runtime.

## Source archive distinction

The downloadable `rtl8852au-source-bundle.zip` is a separately stored, unchanged archive. Its Makefile default remains `CONFIG_CONCURRENT_MODE = n`. To reproduce the repository's source configuration with that archive, extract it to a clean directory and apply the patch from the source root:

```bash
patch -p1 < /path/to/patches/0001-enable-concurrent-mode.patch
```

Check that the Makefile still contains the expected `n` line before applying the patch. Do not apply it twice.

## Validation status

The repository Makefile change and its patch are now aligned. The DKMS build configuration also passes `CONFIG_CONCURRENT_MODE=y` explicitly and uses two parallel jobs. This is a **source configuration update and source-code review only**. The updated default has not yet been used for a new build or hardware test. The existing project status records the earlier concurrent-mode build, which used the explicit command-line override `CONFIG_CONCURRENT_MODE=y`; that earlier evidence must not be confused with validation of this newly applied default.

A future validation should separately record the build result, the runtime `iw list` interface combinations, and a controlled two-interface test. Monitor-mode stability and packet injection remain separate claims requiring their own evidence.
