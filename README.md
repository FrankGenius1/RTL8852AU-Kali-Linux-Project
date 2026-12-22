# RTL8852AU Kali Linux Project

![TP-Link Archer TX20U Plus — official product photo](https://static.tp-link.com/upload/image-line/Archer_TX20U_Plus_2000px_normal_20230809095804d.jpg)

*Product image: TP-Link Archer TX20U Plus. Official product image from [TP-Link](https://www.tp-link.com/de/home-networking/wifi-router/archer-tx20u-plus/); shown for hardware identification, not as a project-produced photograph.*

![RTL8852AU concurrent-mode build architecture](assets/images/rtl8852au-dual-interface-build.svg)

**Independent hardware investigation and technical documentation**

> **Installation guide:** Start here: [BUILD-AND-INSTALL.md – complete build and installation instructions](BUILD-AND-INSTALL.md). It covers the recorded Kali/kernel environment, concurrent-mode build command, manual module installation, optional DKMS installation, reboot, and verification.

This repository records an investigation of the TP-Link Archer TX20U Plus New USB Wi-Fi adapter (Realtek RTL8852AU, USB ID 2357:013f) on Kali Linux.

The driver source and kernel-compatibility work originate in and include contributions from the upstream [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build) project. This repository distinguishes that upstream work from the hardware observations made for this project.

## Latest project status — 2026-12-06

Test environment: Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`, x86_64, Oracle VirtualBox.

The current driver build has now been installed through DKMS and verified after a reboot:

- DKMS package: `rtl8852au/1.18.0`.
- DKMS status: installed for `7.2.15+kali-amd64`.
- Installed module path: `/lib/modules/7.2.15+kali-amd64/updates/dkms/8852au.ko.xz`.
- The module was loaded after reboot.
- The loaded module's `srcversion` matched the installed DKMS module's `srcversion`.

With the TP-Link adapter attached, the driver exposed `wlan0` and `wlan1` under the same `phy#0`. Both interfaces were in managed mode, and a scan on each interface returned results.

The runtime `iw list` output advertised these interface combinations:

- Up to two `managed` or `P2P-client` interfaces.
- Up to one `AP` or `P2P-GO` interface.
- Maximum total of two interfaces.
- One channel.

**Managed mode and monitor mode have both been practically demonstrated with this RTL8852AU driver in earlier extended tests.** They are established project findings and are not pending validation. The current runtime snapshot additionally confirms two managed interfaces under one PHY and successful scans on both. This is separate from proving two independent simultaneous WLAN connections or sustained concurrent traffic, which remain unverified. Packet injection is also a separate feature and is not claimed as verified here. No private network names or credentials are included in this project record.

The source Makefile defaults to `CONFIG_CONCURRENT_MODE = y`; the DKMS build configuration also explicitly passes `CONFIG_CONCURRENT_MODE=y` and limits parallel compilation to two jobs. See [the source-change note](SOURCE-CONCURRENT-MODE-CHANGE.md), [dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md), and [project status](PROJECT-STATUS.md).

## Source archives and release

The repository contains [rtl8852au-source-bundle.zip](rtl8852au-source-bundle.zip) (approximately 11.25 MB). Use GitHub's **Download raw file** option to retrieve this source archive. Its SHA-256 is recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256).

The GitHub [Release v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0) is the latest published milestone. It includes the prebuilt kernel module `8852au-build-2026-12-06.ko` for the tested Kali kernel `7.2.15+kali-amd64` (x86_64). This is a kernel-specific module, not a universal binary for other kernel versions; use the repository source and DKMS instructions for other kernels.

The separate GitHub [Release v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0) includes the uploaded project snapshot RTL8852AU-Abschlussstand-2026-11-27.zip (approximately 11.35 MB). The two ZIP files have different names and contents and should not be treated as interchangeable. Release v0.1.0 is the initial published documentation milestone. GitHub reports it as a normal published release, not a pre-release; its attached ZIP is an older 2026-11-27 snapshot.

The source archive passed an integrity test and contains the rtl8852au-1.18.0 source tree. The firmware checksum included in the archive matches its firmware file. Its original Makefile default is `CONFIG_CONCURRENT_MODE = n`; the repository's source Makefile has the concurrent-mode default enabled, and the preserved patch documents that one-line change. The DKMS build passes the option explicitly.

## Documentation

- [Published release notes — v0.2.0](RELEASE_NOTES_v0.2.0.md)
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
