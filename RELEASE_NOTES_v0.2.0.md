# Draft release notes — v0.2.0

**Status: prepared for review; not yet published.**

## RTL8852AU Kali Linux Project — December 6, 2026 documentation update

This release candidate updates the project record for the TP-Link Archer TX20U Plus New / Realtek RTL8852AU USB adapter (USB ID `2357:013f`) on Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`.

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

This is a project documentation release, not a claim that a new standalone binary driver package has been published. The existing v0.1.0 asset is an older snapshot dated 2026-11-27. Do not attach that old ZIP to v0.2.0 as though it contained the December 6 changes.

### Included documentation

- Updated README and project status.
- Updated DKMS build and installation notes.
- Updated dual-interface observations.
- Updated final technical report.
- Clarified release asset scope and source archive distinction.

### Suggested release title

RTL8852AU Project — DKMS Installation and Dual-Interface Runtime Checks

### Suggested GitHub release description

The December 6, 2026 documentation milestone records a successful DKMS installation for Kali Linux kernel 7.2.15, persistence after reboot, two managed interfaces exposed under one PHY, separate successful scans on both interfaces, and the runtime interface-combination declaration.

The project does not claim fully validated simultaneous dual-connection operation, monitor-mode stability, or packet injection. See the repository documentation for the exact test scope and limitations.
