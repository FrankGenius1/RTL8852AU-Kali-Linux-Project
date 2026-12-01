# RTL8852AU Kali Linux Project

**Independent hardware investigation and technical documentation**

This repository records an investigation of the TP-Link Archer TX20U Plus New USB Wi-Fi adapter (Realtek RTL8852AU, USB ID `2357:013f`) on Kali Linux.

The driver source and kernel-compatibility work originate in and include contributions from the upstream [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build) project. This repository distinguishes that upstream work from the hardware observations made for this project.

## Project findings

In the recorded Kali Linux Rolling 2026.3 / kernel `7.2.15+kali-amd64` environment:

- The adapter was recognized and the `8852au` module was loaded.
- Two wireless interface names, `wlan0` and `wlan1`, were observed.
- NetworkManager recognized the interfaces.
- A scan on `wlan1` returned results.

**Important limitation:** Seeing two interface names does not, by itself, prove fully concurrent operation. The available records do not yet conclusively validate simultaneous VIF use, monitor-mode stability, or packet injection. See [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md) and the [Final technical report](FINAL-TECHNICAL-REPORT.md).

## Source archive

The repository contains [`rtl8852au-source-bundle.zip`](rtl8852au-source-bundle.zip) (approximately 11.25 MB). Use GitHub's **Download raw file** option to retrieve it.

**Archive verification is still pending.** Its internal file tree, exact relationship to the source tree used in the recorded tests, and a clean extraction/build have not yet been verified. The archive must therefore not be treated as a confirmed reproducible release. It is not attached as an asset to GitHub Release [v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0), which is a documentation milestone.

## Documentation

- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
- [Linux 7.2 compatibility notes](LINUX-7.2-COMPATIBILITY.md)
- [Repository contents and archive-verification plan](REPOSITORY-CONTENTS.md)

## Attribution and scope

This is an independent project record, not an official release by Realtek, TP-Link, Kali Linux, or the upstream repository maintainer. Upstream source, licensing, and attribution notices must be preserved when the source archive is validated or redistributed.

The project reports only the tests and observations documented here. Configuration options and upstream feature descriptions are not substitutes for practical validation on the stated adapter and kernel.
