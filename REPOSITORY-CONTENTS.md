# Repository contents and release readiness

## Current repository layout

The default branch contains:
- Project-specific status and test documentation.
- Technical reports and Linux 7.2 compatibility notes.
- A source archive named `rtl8852au-source-bundle.zip` (11,253,024 bytes).
- Project graphics under `assets/images/`.
- Driver-related top-level build and packaging files, including `Makefile`, `dkms.conf`, and DKMS helper scripts.

The extracted driver source directories are inside the ZIP archive rather than at the repository root. Inspection confirmed 947 ZIP entries under the top-level directory `rtl8852au-1.18.0/`, including `core/`, `phl/`, `include/`, and `os_dep/`. The archive's `dkms.conf` declares package version `1.18.0`.

## Archive verification completed

- ZIP integrity test passed.
- The uploaded archive was byte-for-byte matched to the GitHub repository object using its Git blob SHA-1.
- The archive's firmware SHA-256 entry was checked against the included firmware file and matched.
- The archive SHA-256 is recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256): `86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760`.
- The archive contains a GPL-2.0 license file.

## Remaining verification

1. Establish whether this exact archive is the same source tree and revision used for the earlier Kali installation; the recorded installed module version string differs from the archive's DKMS package version.
2. Perform a clean extraction and build against the target kernel and headers.
3. Validate the intended concurrent configuration separately. The archive's default Makefile sets `CONFIG_CONCURRENT_MODE = n`; `include/drv_conf.h` then sets `CONFIG_IFACE_NUMBER = 1`. The concurrent interface-combination advertisement is conditional on an interface count of at least two.
4. Preserve all upstream attribution and licence notices.

## Release status

GitHub Release `v0.1.0` remains a prerelease documentation milestone with no attached binary assets. The archive is present in the repository, but a clean reproducible build and the intended dual-interface configuration have not yet been validated.

## Related documentation

- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Current project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
