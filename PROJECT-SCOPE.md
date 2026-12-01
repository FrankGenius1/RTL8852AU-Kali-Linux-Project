# Project scope, source origin and verification boundaries

## What this repository documents

This repository combines RTL8852AU driver-source material and technical documentation with a hardware investigation performed on Kali Linux. The recorded local test target is the TP-Link Archer TX20U Plus New (USB ID `2357:013f`) on Kali Linux Rolling 2026.3 with kernel `7.2.15+kali-amd64`.

## Source provenance

Some imported upstream documentation and release-history files in this repository refer to the community project [WimLee115/rtl8852au-build](https://github.com/WimLee115/rtl8852au-build), including its kernel compatibility work, contributors and release notes. Those changes and claims remain attributable to their original authors. The project README has been narrowed to this repository's own scope and recorded observations. Do not imply that upstream patches, CI results, hardware tests, dashboard components or maintenance work were created or independently reproduced by this project.

The repository also contains `rtl8852au-source-bundle.zip`. Its exact contents and relationship to the source tree used in the local test have not yet been independently verified. Treat it as an available archive, not as a verified reproducible release package, until its contents, version and checksum are checked.

## Results independently recorded for this project

- Adapter: TP-Link Archer TX20U Plus New, USB ID `2357:013f`.
- Environment: Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`, x86_64, VirtualBox.
- Module name observed: `8852au`.
- Two interface names, `wlan0` and `wlan1`, were observed.
- NetworkManager recognized the interfaces.
- A scan on `wlan1` returned scan results.

See [PROJECT-STATUS.md](PROJECT-STATUS.md), [DUAL-INTERFACE-OBSERVATIONS.md](DUAL-INTERFACE-OBSERVATIONS.md) and [FINAL-TECHNICAL-REPORT.md](FINAL-TECHNICAL-REPORT.md).

## Claims not yet established by the recorded evidence

The observations above do not by themselves prove simultaneous independent operation of both interfaces, all concurrent VIF mode combinations, sustained stability, monitor-mode reliability or successful packet injection. These require separate, repeatable tests with logs and configuration details.

For a file-by-file view of the current repository and the remaining archive checks, see [REPOSITORY-CONTENTS.md](REPOSITORY-CONTENTS.md).

## Publication rule

Before creating a binary release, verify the source archive against the exact tested source tree, record its version and SHA-256, and document the build configuration. Keep upstream attribution and licence notices intact. Do not describe an unverified archive as the final tested driver.
