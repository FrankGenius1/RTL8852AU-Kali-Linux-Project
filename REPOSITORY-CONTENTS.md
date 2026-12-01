# Repository contents and release readiness

## Current repository layout

The default branch currently contains:
- Project-specific status and test documentation.
- Technical reports and Linux 7.2 compatibility notes.
- A source archive named `rtl8852au-source-bundle.zip` (11,253,024 bytes).
- Project graphics under `assets/images/`.
- Driver-related top-level build and packaging files, including `Makefile`, `dkms.conf`, and DKMS helper scripts.

The extracted driver source directories (for example, `core/`, `hal/`, `phl/`, and `os_dep/`) are not present as separate top-level directories in the current repository tree. They may be contained inside the ZIP archive, but that has not yet been verified. The presence of individual top-level build or packaging files does not establish that the repository root is a complete, independently buildable driver source tree.

## Archive verification still required

Before presenting the ZIP as a verified source release:
1. Download and inspect the archive.
2. Confirm the expected source directory structure and source revision.
3. Compare it with the exact source tree used for the recorded Kali build.
4. Generate and publish a SHA-256 checksum for the archive itself.
5. Confirm that required licence and attribution files are included.
6. Test extraction and build instructions from a clean directory.

Until those checks are complete, describe the ZIP only as an available source archive of unverified contents.

## Release status

GitHub Release `v0.1.0` is a prerelease documentation milestone and currently has no attached binary assets. It must not be described as a completed binary driver release.

## Related documentation

- [Project scope and source provenance](PROJECT-SCOPE.md)
- [Current project status](PROJECT-STATUS.md)
- [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md)
- [Final technical report](FINAL-TECHNICAL-REPORT.md)
