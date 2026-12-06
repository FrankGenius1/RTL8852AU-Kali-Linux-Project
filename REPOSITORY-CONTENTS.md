# Repository contents and release readiness

## Current repository layout

The default branch contains:
- Project-specific status and test documentation.
- Technical reports and Linux 7.2 compatibility notes.
- A source archive named rtl8852au-source-bundle.zip (11,253,024 bytes).
- Project graphics under assets/images/.
- Driver-related top-level build and packaging files, including Makefile, dkms.conf, and DKMS helper scripts.

The extracted driver source directories are inside the source ZIP archive rather than at the repository root. Inspection confirmed 947 ZIP entries under the top-level directory rtl8852au-1.18.0/, including core/, phl/, include/, and os_dep/. The archive's dkms.conf declares package version 1.18.0.

## Archive verification completed

- ZIP integrity test passed.
- The source archive was byte-for-byte matched to the GitHub repository object using its Git blob SHA-1.
- The archive's firmware SHA-256 entry was checked against the included firmware file and matched.
- The source archive SHA-256 is recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256): 86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760.
- The archive contains a GPL-2.0 license file.

## Remaining verification

1. The exact source archive has not been proven byte-for-byte identical to the local source tree used for the December 6 DKMS build.
2. A clean extraction/build from the published source archive against the target kernel and headers has not yet been recorded.
3. Practical simultaneous independent WLAN connections and sustained simultaneous traffic remain unverified. The runtime interface-combination declaration is documented above, but it is not a substitute for simultaneous-use testing.
4. Monitor-mode stability and packet injection remain unvalidated.
5. Preserve all upstream attribution and licence notices.

## Release status

GitHub Release [v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0) remains the initial documentation milestone. It is a normal published release, not a pre-release. Its sole uploaded asset is the older `RTL8852AU-Abschlussstand-2026-11-27.zip` snapshot (11,345,301 bytes); it does not contain the December 6 updates and is not the same file as `rtl8852au-source-bundle.zip`.

GitHub Release [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0) is published and marked as the latest release. It includes the prebuilt module asset [`8852au-build-2026-12-06.ko`](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/download/v0.2.0/8852au-build-2026-12-06.ko), intended only for Kali kernel `7.2.15+kali-amd64` on `x86_64`. It is kernel-specific and is not a universal binary or a replacement for the source/DKMS workflow on other kernels.

The current repository state is also available through GitHub's automatically generated source archives (ZIP and tar.gz) for the selected commit or tag.

## Related documentation

- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Current project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
