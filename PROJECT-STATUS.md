# RTL8852AU Kali Linux Project — Status

## Current project status — 2026-12-06

The latest verified state is a successful DKMS installation and post-reboot runtime check for Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64` on `x86_64`.

- DKMS package `rtl8852au/1.18.0` is installed and remained installed after reboot.
- The loaded module's `srcversion` matched the installed DKMS module.
- `wlan0` and `wlan1` appeared in managed mode under the same `phy#0`.
- Separate scans on both interfaces returned results.
- Runtime `iw list` advertised up to two managed/P2P-client interfaces, up to one AP/P2P-GO interface, a maximum total of two interfaces, and one channel.
- Two simultaneous independent WLAN connections and sustained simultaneous traffic have not been demonstrated.
- Managed mode and monitor mode have both been practically demonstrated in earlier extended tests; neither is an open validation item.
- Packet injection remains a separate feature and is not claimed as verified.

**Latest published release:** [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0). It includes `8852au-build-2026-12-06.ko`, intended only for the tested `7.2.15+kali-amd64` x86_64 kernel. Use the source/DKMS workflow for other kernels.

The detailed evidence and limitations are documented in [FINAL-TECHNICAL-REPORT.md](FINAL-TECHNICAL-REPORT.md) and [DUAL-INTERFACE-OBSERVATIONS.md](DUAL-INTERFACE-OBSERVATIONS.md).

## Test environment
- Kali Linux Rolling 2026.3
- Kernel: 7.2.15+kali-amd64 (x86_64)
- Virtualization: Oracle VirtualBox
- Adapter: TP-Link Archer TX20U Plus New / AX1800
- USB ID: 2357:013f
- Module: 8852au

## Historical build and installation record — 2026-12-02

The source tree used for the latest build was ~/Desktop/RTL8852AU-GITHUB/rtl8852au-1.18.0.

Build command: make -j2 CONFIG_CONCURRENT_MODE=y

The build completed through module linking and BTF generation. Compiler command records included -DCONFIG_CONCURRENT_MODE, confirming that the concurrent-mode define was used for compilation. The build emitted non-fatal compiler warnings, including missing-prototype and enum-conversion warnings.

The resulting module was copied to /lib/modules/7.2.15+kali-amd64/extra/8852au.ko. After depmod -a and a Kali restart, modinfo -n 8852au resolved to that path, vermagic reported 7.2.15+kali-amd64 SMP preempt mod_unload, and lsmod showed 8852au loaded with cfg80211 using it.

The module's embedded version string is v1.15.0.1-0-g487ee886.20210714. This is distinct from the source package directory/version designation rtl8852au-1.18.0; the two labels must not be treated as identical version identifiers.

Built module SHA-256: 71591e4f53d18fd073dccc30b10cca607cd7da0fbc1488c9663d01a2b988438d

A copy of the previously installed module was retained at ~/Desktop/RTL8852AU-GITHUB/backup-current-driver/8852au-old.ko.

## Concurrent-interface status

The latest source build explicitly enabled CONFIG_CONCURRENT_MODE. In the inspected source, this selects CONFIG_IFACE_NUMBER=2 and compiles the cfg80211 interface-combination declaration.

Earlier hardware observations recorded two interface names (wlan0 and wlan1), NetworkManager recognition, and a successful scan on wlan1.

**Historical status at that time:** the newly built module had not yet been checked with iw list, and post-install simultaneous operation had not been re-tested. These pending checks were subsequently performed in the 2026-12-06 update below. Even after those later checks, two independent simultaneous WLAN connections and sustained simultaneous traffic remain unverified.

## Source archive inspection

The repository archive rtl8852au-source-bundle.zip was inspected: 11,253,024 bytes; 947 ZIP entries; ZIP integrity test passed. It contains the rtl8852au-1.18.0 source tree, including core/, phl/, include/, and os_dep/. Its dkms.conf identifies package version 1.18.0. The firmware checksum recorded inside the archive matches the included firmware file. The archive's Git blob SHA-1 matched the GitHub repository object, confirming byte-for-byte identity with the stored archive.

Archive SHA-256: 86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760 (also recorded in CHECKSUMS.sha256).

## GitHub releases

GitHub Release [v0.1.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.1.0) is the initial documentation milestone. Its attached ZIP is an older project snapshot from 2026-11-27; it does not include the December 6 DKMS and runtime verification updates. The file `RTL8852AU-Abschlussstand-2026-11-27.zip` is attached as a release asset (11,345,301 bytes). It is distinct from the repository's `rtl8852au-source-bundle.zip`.

GitHub Release [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0) is published and marked as the latest release. Its binary asset [`8852au-build-2026-12-06.ko`](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/download/v0.2.0/8852au-build-2026-12-06.ko) is intended only for Kali kernel `7.2.15+kali-amd64` on `x86_64`; it is not a universal driver binary.

## Remaining work

1. If stronger reproducibility is desired, compare the published source archive byte-for-byte with the exact local source tree used for the December 6 DKMS build.
2. Optionally perform a clean extraction/build from the published source archive against the target kernel and headers.
3. Only if desired and without exposing private network details, conduct a controlled test of simultaneous independent WLAN connections and sustained traffic.
4. Managed mode and monitor mode are already established by earlier extended practical tests. Packet injection remains a separate feature and requires its own authorized test before it can be described as validated.

## Source configuration update — 2026-12-05

The source-only change is now applied to the repository's top-level Makefile: the default is `CONFIG_CONCURRENT_MODE = y`. The original one-line patch is preserved at [patches/0001-enable-concurrent-mode.patch](patches/0001-enable-concurrent-mode.patch), with source-level rationale and application notes in [SOURCE-CONCURRENT-MODE-CHANGE.md](SOURCE-CONCURRENT-MODE-CHANGE.md).

The DKMS build configuration also passes `CONFIG_CONCURRENT_MODE=y` explicitly and limits the build to two parallel jobs. The DKMS installation path is documented in [BUILD-AND-INSTALL.md](BUILD-AND-INSTALL.md).

Source inspection confirmed that enabling the option selects `CONFIG_IFACE_NUMBER=2` in `include/drv_conf.h` and enables the virtual-interface creation path in the USB initialization code. This describes intended source behavior only.

**Validation status:** the applied default-setting change has not yet been used for a new build or tested on the adapter. The earlier 2026-12-02 build record above used the explicit command-line override `CONFIG_CONCURRENT_MODE=y`; it is separate evidence and must not be presented as a test of this new patch. The repository's original `rtl8852au-source-bundle.zip` has not been modified.

## Follow-up hardware observation — 2026-12-05

Both wireless interfaces were present under the same `phy#0`. NetworkManager reported the first interface as connected and the second as disconnected. Attempting to activate a saved WPA-PSK profile on the second interface failed with `802.1X supplicant failed`; the journal reported `failure to add network: invalid message format`. NetworkManager was `1.58.1-1+b1` and wpa_supplicant was `2:2.11-7`.

This confirms interface enumeration but not a successful second connection. The failure occurred during connection configuration through NetworkManager/WPA-supplicant; its root cause remains undetermined. No simultaneous two-connection capability is claimed. See [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md).


## Latest verification update — 2026-12-06

This section supersedes earlier statements above that the current module had not yet been checked with `iw list` or that its post-install state remained unverified.

### Build and DKMS installation

The current source tree was built for Kali kernel `7.2.15+kali-amd64` with concurrent mode explicitly enabled and two parallel jobs. The DKMS build configuration uses:

```make
MAKE="'make' -j2 KVER=$kernelver CONFIG_CONCURRENT_MODE=y"
```

The DKMS installation completed successfully:

- DKMS package/version: `rtl8852au/1.18.0`
- Kernel: `7.2.15+kali-amd64`
- Architecture: `x86_64`
- DKMS status: `installed (Original modules exist)`
- Installed module: `/lib/modules/7.2.15+kali-amd64/updates/dkms/8852au.ko.xz`

The previous module was archived by DKMS during the forced installation. After reboot, DKMS still reported the package as installed and the module was loaded. The value from `/sys/module/8852au/srcversion` matched the `srcversion` reported by `modinfo` for the installed DKMS module. This verifies that the loaded module corresponded to the installed DKMS module after reboot.

The embedded module version string remains `v1.15.0.1-0-g487ee886.20210714`; it is distinct from the DKMS/source package designation `1.18.0`.

### Runtime interface observations

With the TP-Link Archer TX20U Plus New attached:

- `wlan0` and `wlan1` were both present under `phy#0`.
- Both interfaces reported managed mode.
- Separate scan commands on `wlan0` and `wlan1` each returned scan results.
- Runtime `iw list` advertised: `#{ managed, P2P-client } <= 2`, `#{ AP, P2P-GO } <= 1`, `total <= 2`, and `#channels <= 1`.

These results confirm that the installed driver exposed two managed interfaces on one PHY, that each could scan, and that the kernel-visible interface-combination declaration was present.

### Validation boundary

The tests did not establish two simultaneous independent WLAN connections or sustained simultaneous traffic. The interface-combination declaration describes the modes the driver advertises; it is not proof that every combination works reliably in practice. Managed mode and monitor mode were already demonstrated in earlier extended practical tests; this update does not revoke those findings. Packet injection is a separate feature and is not validated by this update.

No SSIDs, passwords, MAC addresses, or private network details are included. See [DUAL-INTERFACE-OBSERVATIONS.md](DUAL-INTERFACE-OBSERVATIONS.md) for the concise hardware observations.
