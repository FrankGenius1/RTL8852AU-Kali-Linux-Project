# Linux 7.2 Compatibility Notes — RTL8852AU

## Scope

This document records compatibility-related source preparation and adjustments associated with investigating/building the RTL8852AU driver for Kali Linux Rolling 2026.3 and kernel `7.2.15+kali-amd64`.

It is a summary of the changes noted in the project record, not a complete patch set or independently verified upstream fix.

## Recorded target environment

- Distribution: Kali Linux Rolling 2026.3
- Kernel: `7.2.15+kali-amd64`
- Architecture: `x86_64`
- USB adapter: TP-Link Archer TX20U Plus New / AX1800
- USB ID: `2357:013f`
- Driver family: Realtek RTL8852AU (`8852au`)
- Prepared source tree: `rtl8852au-1.18.0`

## Compatibility adjustments recorded

The source-preparation notes identify two areas of Linux 7.2 compatibility work:

1. **Kernel-header feature detection:** Makefile handling was adjusted around the availability of the header symbol `WIPHY_FLAG_SUPPORTS_5_10_MHZ`. The goal of this compatibility handling was to account for kernel-header differences without assuming the symbol is available in every target kernel.
2. **Source-path handling for builds:** The source preparation included an adjustment involving `RTL_SRC=$(M)`, intended to address how the build references the driver source directory.

The available project record does not include a complete, verified diff for these adjustments. Exact patch details, file locations and upstream status therefore remain unspecified here.

## Build configuration context

The recorded preparation included:

- `CONFIG_RTL8852A=y`
- `CONFIG_USB_HCI=y`
- `CONFIG_CONCURRENT_MODE=n`
- `CONFIG_WIFI_MONITOR=y`
- `CONFIG_WIFI_6=y`

PCI, SDIO and GSPI support were disabled in that recorded configuration. These settings describe the recorded build preparation and should not be interpreted as a universal recommended configuration.

## Recorded installation observations

The module was recorded installed at:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

Recorded module version string:

```
v1.15.0.1-0-g487ee886.20210714
```

The source tree designation (`rtl8852au-1.18.0`) and module version string above are separate identifiers and are not asserted to match.

## Verification limits

The record establishes that the driver was installed and loaded in the target environment, that two interface names (`wlan0` and `wlan1`) were observed, and that a scan on `wlan1` succeeded in a recorded test.

It does not provide a complete diff or a standalone, repeatable test proving that each compatibility edit is independently responsible for the successful build. Nor does the record conclusively validate full simultaneous VIF operation, monitor-mode operation or packet injection for this exact configuration.

## Reproducibility recommendations

For future kernel targets, record:

- Kernel release and matching headers.
- Exact source revision and local diff.
- Build configuration.
- Build output and errors/warnings.
- Installed module metadata.
- Actual test outcomes.

Avoid applying these adjustments blindly to other driver forks or kernel versions.

## Collaboration acknowledgement

This compatibility note was prepared as part of the project owner's technical collaboration with **ChatGPT (OpenAI)**, under the personal collaboration name **Genius**, assigned by the project owner.

This is an independently maintained project and does not imply official endorsement by OpenAI, Kali Linux, Realtek or TP-Link.
