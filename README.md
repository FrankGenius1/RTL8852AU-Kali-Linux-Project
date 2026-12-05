# RTL8852AU Kali Linux Project

![TP-Link Archer TX20U Plus — official product photo](https://static.tp-link.com/upload/image-line/Archer_TX20U_Plus_2000px_normal_20230809095804d.jpg)

*Product image: TP-Link Archer TX20U Plus. Official product image from [TP-Link](https://www.tp-link.com/de/home-networking/wifi-router/archer-tx20u-plus/); shown for hardware identification, not as a project-produced photograph.*

![RTL8852AU concurrent-mode build architecture](assets/images/rtl8852au-dual-interface-build.svg)

**Independent hardware investigation and technical documentation**

> **Installation guide:** Start here: [BUILD-AND-INSTALL.md – complete build and installation instructions](BUILD-AND-INSTALL.md). It covers the recorded Kali/kernel environment, concurrent-mode build command, manual module installation, optional DKMS installation, reboot, and verification.

This repository records an investigation of the TP-Link Archer TX20U Plus New USB Wi-Fi adapter (Realtek RTL8852AU, USB ID 2357:013f) on Kali Linux.

The driver source and kernel-compatibility work originate in and include contributions from the upstream [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build) project. This repository distinguishes that upstream work from the hardware observations made for this project.

## Latest project status

On Kali Linux Rolling 2026.3 with kernel 7.2.15+kali-amd64, the project has now:
- Built the driver with CONFIG_CONCURRENT_MODE=y.
- Confirmed -DCONFIG_CONCURRENT_MODE in the compiler command records.
- Installed the resulting 8852au.ko in the kernel's extra module directory.
- Rebooted and confirmed that 8852au is loaded.

The adapter was previously observed exposing two wireless interface names, wlan0 and wlan1; NetworkManager recognized them, and a scan on wlan1 returned results.

**Source configuration update — 2026-12-05:** The repository's top-level source Makefile now defaults to `CONFIG_CONCURRENT_MODE = y`. The one-line patch is retained for applying the same change to a clean copy of the original source ZIP, which remains unchanged. This updated repository default has not yet been rebuilt or hardware-tested; see [the source-change note](SOURCE-CONCURRENT-MODE-CHANGE.md) and [patch file](patches/0001-enable-concurrent-mode.patch).

**Current hardware check — 2026-12-05:** The adapter exposed `wlan0` and `wlan1` under the same `phy#0`. NetworkManager showed `wlan1` connected and `wlan0` disconnected. An attempt to activate a saved WPA-PSK profile on `wlan0` failed inside the NetworkManager/WPA-supplicant activation sequence with `failure to add network: invalid message format`. This is a recorded connection failure; its cause has not been established, and it is not evidence that the driver itself cannot support concurrent interfaces.

**Important limitation:** Two interfaces being enumerated, and the driver advertising interface combinations, do not prove simultaneous independent operation. The project confirms the concurrent-mode build and module load, but does not yet claim fully validated concurrent VIF operation, monitor-mode stability, or packet injection. See [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md) and the [Project status](PROJECT-STATUS.md).

## Source archives and release

The repository contains [rtl8852au-source-bundle.zip](rtl8852au-source-bundle.zip) (approximately 11.25 MB). Use GitHub's **Download raw file** option to retrieve this source archive. Its SHA-256 is recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256).

The separate GitHub [Release v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0) includes the uploaded project snapshot RTL8852AU-Abschlussstand-2026-11-27.zip (approximately 11.35 MB). The two ZIP files have different names and contents and should not be treated as interchangeable. Release v0.1.0 is currently marked as a pre-release documentation milestone.

The source archive passed an integrity test and contains the rtl8852au-1.18.0 source tree. The firmware checksum included in the archive matches its firmware file. Its default Makefile setting is CONFIG_CONCURRENT_MODE = n; the latest recorded build explicitly overrode this with CONFIG_CONCURRENT_MODE=y.

## Documentation

- [Build and installation instructions](BUILD-AND-INSTALL.md)
- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
- [Linux 7.2 compatibility notes](LINUX-7.2-COMPATIBILITY.md)
- [Repository contents and archive-verification plan](REPOSITORY-CONTENTS.md)
- [Concurrent-mode source change and patch](SOURCE-CONCURRENT-MODE-CHANGE.md)
- [Image assets and diagram notes](assets/images/README.md)

## Upstream contributors and acknowledgements

The driver used as the basis for this investigation builds on work from the wider RTL8852AU Linux community. The following people and organisations are credited by the upstream [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build) project. Their contributions belong to that upstream project and its history; they are acknowledged here in recognition of the source code and community work on which this project relies.

- **Realtek Semiconductor Corp.** — original vendor driver.
- **[lwfinger](https://github.com/lwfinger)** — long-running community Linux packaging.
- **[morrownr](https://github.com/morrownr)** — USB Wi-Fi adapter documentation, USB-ID references and maintenance patterns.
- **[Joan Sala (jsiwrk)](https://github.com/jsiwrk)** — TP-Link Archer TX35U Plus USB ID and a kernel 6.8 build fix.
- **[74Thirsty (gadgetsaavy)](https://github.com/74Thirsty)** — D-Link DWA-1850 USB ID and Parrot OS testing.
- **[Omelug](https://github.com/Omelug)** — hardware report that helped identify DKMS module-path and USB-hub binding issues.
- **[PierreGrillet](https://github.com/PierreGrillet)** — crash reports that helped identify driver stability issues.
- **[WimLee115](https://github.com/WimLee115)** — upstream fork maintenance, kernel-compatibility patches, test suite and dashboard.

For the complete and current upstream acknowledgements, see the upstream [Credits](https://github.com/WimLee115/rtl8852au-build#credits) section and [contributors list](https://github.com/WimLee115/rtl8852au-build/blob/main/CONTRIBUTORS.md).

## Attribution and scope

This is an independent project record, not an official release by Realtek, TP-Link, Kali Linux, or the upstream repository maintainer. Upstream source, licensing, and attribution notices must be preserved when the source archive is validated or redistributed.

The project reports only the tests and observations documented here. Configuration options and upstream feature descriptions are not substitutes for practical validation on the stated adapter and kernel.
