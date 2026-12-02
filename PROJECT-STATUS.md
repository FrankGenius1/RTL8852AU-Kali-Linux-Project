# RTL8852AU Kali Linux Project — Status

## Test environment
- Kali Linux Rolling 2026.3
- Kernel: `7.2.15+kali-amd64` (x86_64)
- Virtualization: Oracle VirtualBox
- Adapter: TP-Link Archer TX20U Plus New / AX1800
- USB ID: `2357:013f`
- Module: `8852au`

## Latest build and installation record — 2026-12-02

The source tree used for the latest build was:
`~/Desktop/RTL8852AU-GITHUB/rtl8852au-1.18.0`

The build was run with:

```bash
make -j2 CONFIG_CONCURRENT_MODE=y
```

The build completed through module linking and BTF generation. Compiler command records included `-DCONFIG_CONCURRENT_MODE`, confirming that the concurrent-mode define was used for compilation. The build emitted compiler warnings (including missing-prototype and enum-conversion warnings), but they were non-fatal and the module build completed.

The resulting module was copied to:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

After `sudo depmod -a` and a Kali restart, the following checks succeeded:

- `modinfo -n 8852au` resolved to the path above.
- `vermagic` reported `7.2.15+kali-amd64 SMP preempt mod_unload`.
- `lsmod` showed `8852au` loaded, with `cfg80211` using it.

The module's embedded version string is `v1.15.0.1-0-g487ee886.20210714`. This is distinct from the source package directory/version designation `rtl8852au-1.18.0`; the two labels must not be treated as identical version identifiers.

The built module SHA-256 recorded during the build was:

`71591e4f53d18fd073dccc30b10cca607cd7da0fbc1488c9663d01a2b988438d`

A copy of the previously installed module was retained at:
`~/Desktop/RTL8852AU-GITHUB/backup-current-driver/8852au-old.ko`

## Concurrent-interface status

The latest source build explicitly enabled `CONFIG_CONCURRENT_MODE`. In the inspected source, this selects `CONFIG_IFACE_NUMBER=2` and compiles the cfg80211 interface-combination declaration.

Earlier hardware observations recorded two interface names (`wlan0` and `wlan1`), NetworkManager recognition, and a successful scan on `wlan1`.

**Not yet confirmed:** the current newly built module has not yet been checked with `iw list` for its advertised interface combinations, nor has simultaneous operation of both interfaces been re-tested after this installation. The build configuration and module load are confirmed; full practical concurrent VIF operation is not yet claimed.

## Source archive inspection

The repository archive `rtl8852au-source-bundle.zip` was inspected:
- 11,253,024 bytes; 947 ZIP entries.
- ZIP integrity test passed.
- Contains the `rtl8852au-1.18.0/` source tree, including `core/`, `phl/`, `include/`, and `os_dep/`.
- `dkms.conf` identifies package version `1.18.0`.
- The firmware checksum recorded inside the archive matches the included firmware file.
- The uploaded archive's Git blob SHA-1 matched the GitHub repository object, confirming byte-for-byte identity with the stored archive.

Archive SHA-256: `86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760` (also recorded in [CHECKSUMS.sha256](CHECKSUMS.sha256)).

## Remaining work
1. Update the repository with the latest build and installation record.
2. When convenient, perform a short, targeted `iw list` check and one controlled two-interface test; no lengthy troubleshooting session is required.
3. Attach the source archive to GitHub Release `v0.1.0` if a release asset is still desired. It is currently stored in the repository, not attached as a release asset.
