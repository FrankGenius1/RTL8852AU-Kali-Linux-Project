# RTL8852AU Kali Linux Project — Status

## Test environment
- Kali Linux Rolling 2026.3
- Kernel: `7.2.15+kali-amd64` (x86_64)
- Adapter: TP-Link Archer TX20U Plus New
- USB ID: `2357:013f`
- Module: `8852au`

## Recorded result
The adapter was recognized and two WLAN interfaces (`wlan0` and `wlan1`) were observed. NetworkManager recognized the interfaces, and a scan on `wlan1` returned scan results.

## Evidence limits
This status records interface enumeration and scan observations. It does not prove all concurrent interface combinations, sustained simultaneous operation, monitor-mode stability, or packet injection. Those need separate, reproducible tests.

The source archive's default Makefile configuration has `CONFIG_CONCURRENT_MODE = n`. In `include/drv_conf.h`, that results in `CONFIG_IFACE_NUMBER = 1`; the concurrent interface-combination advertisement in `ioctl_cfg80211.c` is only compiled when the interface count is at least two. Therefore, the two observed interface names must not be attributed to a build of this archive with its unchanged default configuration. The exact relationship between the installed module recorded earlier and this archive still needs to be established. A Makefile dry-run in the inspection environment confirmed that `make CONFIG_CONCURRENT_MODE=y` overrides the default and adds the concurrent-mode compiler define; this is not a kernel build or hardware test.

See [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md) for details.

## Source archive inspection
The repository archive `rtl8852au-source-bundle.zip` was inspected:
- 11,253,024 bytes; 947 ZIP entries.
- ZIP integrity test passed.
- Contains the `rtl8852au-1.18.0/` source tree, including `core/`, `phl/`, `include/`, and `os_dep/`.
- `dkms.conf` identifies package version `1.18.0`.
- The firmware checksum recorded inside the archive matches the included firmware file.
- The uploaded archive's Git blob SHA-1 matches the GitHub repository object's SHA-1, confirming that the uploaded file is byte-for-byte the archive stored in the repository.

Archive SHA-256: `86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760` (also recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256)).

## Remaining verification
The archive's relationship to the exact source tree used for the recorded installation has not yet been established, and a clean extraction/build has not yet been run. It is not attached to release v0.1.0 as a binary release asset.
