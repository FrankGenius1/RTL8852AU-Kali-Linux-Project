# Dual-interface observations (RTL8852AU)

## Scope
This page records observations from the Kali Linux 2026.3 / Linux 7.2.15+kali-amd64 test environment using a TP-Link Archer TX20U Plus New (USB ID 2357:013f, RTL8852AU).

## Recorded observations
- The driver module was loaded and the adapter was recognized.
- Two WLAN interfaces, `wlan0` and `wlan1`, were observed in the environment.
- NetworkManager recognized the interfaces.
- A scan performed on `wlan1` returned scan results.

## Important source-configuration finding
The inspected repository archive is package version `1.18.0`. Its Makefile sets `CONFIG_CONCURRENT_MODE = n` by default. In `include/drv_conf.h`, `CONFIG_IFACE_NUMBER` is then defined as `1`. In `os_dep/linux/ioctl_cfg80211.c`, the `wiphy->iface_combinations` entries are assigned only when `CONFIG_IFACE_NUMBER >= 2`.

Consequently, the archive's unchanged default build configuration is a single-interface configuration; it does not establish a concurrent dual-interface build. The earlier observation of `wlan0` and `wlan1` remains valid as an observation from the recorded environment, but the available evidence does not yet identify the exact source/configuration used to produce that loaded module. The previously recorded installed module version string (`v1.15.0.1-0-g487ee886.20210714`) is also distinct from the archive's DKMS package version (`1.18.0`).

A local Makefile dry-run confirmed that passing `CONFIG_CONCURRENT_MODE=y` on the make command line overrides the default `n` and adds `-DCONFIG_CONCURRENT_MODE` to the compiler flags. In `drv_conf.h`, that enables the default `CONFIG_IFACE_NUMBER=2`. The cfg80211 interface-combination table is then compiled in. Its current limits advertise up to two station/P2P-client interfaces and, when AP mode is enabled, an AP/P2P-GO limit controlled by `CONFIG_LIMITED_AP_NUM`; the combination allows only `num_different_channels = 1`. This is a static source/configuration finding, not proof that the hardware successfully runs two interfaces at once.

**Candidate build command (not yet built or tested on the target Kali VM):**

```bash
make clean
make -j"$(nproc)" CONFIG_CONCURRENT_MODE=y
```

The target test must verify the resulting module, `iw list` interface combinations, and actual operation of both interfaces. Do not install this candidate until the build succeeds and the existing working driver has been backed up.

## What these observations do—and do not—establish
The observations document interface enumeration and a successful scan. They are not, by themselves, proof of simultaneous independent operation in every interface-mode combination, sustained throughput, monitor-mode stability, or packet-injection functionality. Those capabilities require separate reproducible tests and should be reported only when results are recorded.

## Environment
- Distribution: Kali Linux Rolling 2026.3
- Kernel: 7.2.15+kali-amd64
- Adapter: TP-Link Archer TX20U Plus New
- USB ID: 2357:013f
- Driver module: 8852au

## Reproducibility
Please report the adapter model and USB ID, kernel version, driver revision, exact build configuration, interface listing, and the exact test performed. Avoid publishing personal network details or captures containing identifiable information.
