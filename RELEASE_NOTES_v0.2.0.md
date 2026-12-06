# Release notes — v0.2.0

**Status: published on December 6, 2026.**

## RTL8852AU Kali Linux Project — December 6, 2026 release

This release updates the project record for the TP-Link Archer TX20U Plus New / Realtek RTL8852AU USB adapter (USB ID `2357:013f`) on Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`.

### Verified since v0.1.0

- Built the `rtl8852au-1.18.0` source with `CONFIG_CONCURRENT_MODE=y`, using two parallel build jobs.
- Installed the driver through DKMS as `rtl8852au/1.18.0`.
- Confirmed DKMS remained installed after reboot.
- Confirmed that the loaded module's `srcversion` matched the installed DKMS module.
- Observed `wlan0` and `wlan1` together under `phy#0`, both in managed mode.
- Ran separate scans on each interface; both returned scan results.
- Confirmed that runtime `iw list` advertised up to two managed/P2P-client interfaces, up to one AP/P2P-GO interface, a total of two interfaces, and one channel.

### Important limitations

These observations do not prove two simultaneous independent WLAN connections or sustained simultaneous traffic. Monitor-mode stability and packet injection have not been validated by this update. No private network identifiers, credentials, MAC addresses, or packet captures are included.

### Version and package clarification

The source/DKMS package designation is `1.18.0`. The module's embedded version string remains `v1.15.0.1-0-g487ee886.20210714`; these are distinct identifiers.

Release v0.2.0 includes the prebuilt kernel module `8852au-build-2026-12-06.ko` for Kali Linux kernel `7.2.15+kali-amd64` (x86_64). This is a kernel-specific module, not a universal binary for other kernel versions and not a replacement for the DKMS source. The v0.1.0 ZIP asset remains an older snapshot dated 2026-11-27 and does not contain the December 6 updates.

### Included documentation

- Updated README and project status.
- Updated DKMS build and installation notes.
- Updated dual-interface observations.
- Updated final technical report.
- Clarified release asset scope and source archive distinction.

### Published GitHub release

The release is published as [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0). The release page contains the prebuilt kernel module asset described above.
