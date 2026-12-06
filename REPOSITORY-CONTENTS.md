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

1. Clarify whether the exact source archive is identical to the local source tree used for the 2026-12-02 build. The build log confirms the concurrent-mode define, and the installed module was loaded successfully, but the available records do not establish a byte-for-byte source-tree match.
2. When convenient, perform a clean extraction/build against the target kernel and headers if reproducibility from the repository archive needs to be demonstrated.
3. Validate the intended concurrent configuration separately. The source archive's default Makefile sets CONFIG_CONCURRENT_MODE = n; include/drv_conf.h then sets CONFIG_IFACE_NUMBER = 1. The concurrent interface-combination advertisement is conditional on an interface count of at least two. The latest local build explicitly overrode the default with CONFIG_CONCURRENT_MODE=y, but post-install simultaneous operation has not yet been verified.
4. Preserve all upstream attribution and licence notices.

## Release status

GitHub Release [v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0) is published as the initial documentation milestone (GitHub reports it as a normal release, not a pre-release). Its sole uploaded asset is an older project snapshot from 2026-11-27 and does not contain the December 6 updates. It has one uploaded asset: RTL8852AU-Abschlussstand-2026-11-27.zip (11,345,301 bytes). This is a separate project snapshot, not the same file as the repository's rtl8852au-source-bundle.zip. The release is not presented as a final validated binary-driver release. A draft for v0.2.0 is being prepared from the current main-branch commit; GitHub can generate a source ZIP for that exact commit or its eventual tag. No custom binary driver package is included.

## Related documentation

- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Current project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
