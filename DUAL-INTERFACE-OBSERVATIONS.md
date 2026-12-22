# Dual-interface observations (RTL8852AU)

## Scope
This page records observations from Kali Linux Rolling 2026.3 / Linux `7.2.15+kali-amd64` using a TP-Link Archer TX20U Plus New (USB ID `2357:013f`, RTL8852AU).

## Earlier hardware observations
- The driver module was loaded and the adapter was recognized.
- Two WLAN interfaces, `wlan0` and `wlan1`, were observed.
- NetworkManager recognized the interfaces.
- A scan performed on `wlan1` returned scan results.

These observations establish interface enumeration and scanning in that earlier driver state. They do not alone prove simultaneous independent operation.

## Concurrent-mode source configuration

The downloadable `rtl8852au-source-bundle.zip` contains the original `rtl8852au-1.18.0` source tree, whose Makefile default remains `CONFIG_CONCURRENT_MODE = n`. The repository's top-level source Makefile has since been changed to default to `y`; see [SOURCE-CONCURRENT-MODE-CHANGE.md](SOURCE-CONCURRENT-MODE-CHANGE.md). In `include/drv_conf.h`, that default results in `CONFIG_IFACE_NUMBER = 1`. In `os_dep/linux/ioctl_cfg80211.c`, the `wiphy->iface_combinations` entries are assigned only when `CONFIG_IFACE_NUMBER >= 2`.

For the latest build, the command used was:

```bash
make -j2 CONFIG_CONCURRENT_MODE=y
```

The actual compiler command records included `-DCONFIG_CONCURRENT_MODE`. The build completed through module linking and BTF generation. This confirms the concurrent-mode compile define was applied to the build. The build emitted non-fatal compiler warnings.

With this define enabled, the inspected source sets `CONFIG_IFACE_NUMBER` to 2 and compiles the cfg80211 interface-combination table. The source advertises a maximum of two interfaces and a single different channel; the precise mode limits depend on the combination table and AP-related configuration.

## Installation and load evidence — 2026-12-02

The resulting `8852au.ko` was copied into:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

After `depmod -a` and a system restart:
- `modinfo -n 8852au` resolved to that module path.
- `vermagic` matched `7.2.15+kali-amd64`.
- `lsmod` showed `8852au` loaded.

The module reported embedded version string `v1.15.0.1-0-g487ee886.20210714`. This differs from the source package designation `1.18.0` and is recorded as reported, not interpreted as the package version.

The SHA-256 recorded for the newly built module was:

`71591e4f53d18fd073dccc30b10cca607cd7da0fbc1488c9663d01a2b988438d`

## Historical note

The statements in the following section that runtime combinations and post-install two-interface checks were not yet confirmed describe the earlier 2026-12-02 state. They are superseded by the **Latest runtime verification — 2026-12-06** section at the end of this document.

## Current evidence limits

Managed mode and monitor mode have both been practically demonstrated with this driver in earlier extended tests. They are established findings, not pending tests. The following additional items are confirmed by the concurrent-interface record:
- The build command explicitly enabled concurrent mode.
- Compiler records contained `-DCONFIG_CONCURRENT_MODE`.
- The resulting module was installed at the kernel's extra-module path.
- The module was found and loaded after reboot.

The following are **not yet confirmed for this newly installed module**:
- The runtime `iw list` output advertises the expected interface combinations.
- Two interfaces can be created and operated simultaneously.
- Sustained concurrent operation, monitor-mode stability, or packet injection.

Therefore, this project records a successful concurrent-mode build and module load, but does not yet claim final practical validation of simultaneous dual-interface operation.

## Reproducibility
For a concise follow-up verification, record:
1. `iw list` supported interface modes and valid interface combinations.
2. The two interface names and their PHY association.
3. One controlled simultaneous-use result.

Record the adapter model, USB ID, kernel version, source revision, exact build configuration, and test outcome. Avoid publishing personal network details or captures containing identifiable information.

## Follow-up connection observation — 2026-12-05

A later check on the same Kali/VirtualBox setup showed both `wlan0` and `wlan1` listed under `phy#0`. NetworkManager reported `wlan1` as connected and `wlan0` as disconnected. A saved WPA-PSK connection profile was assigned to `wlan0`; activation failed with the NetworkManager error `802.1X supplicant failed`. The NetworkManager journal recorded:

```
failure to add network: invalid message format
```

The installed package versions at the time were NetworkManager `1.58.1-1+b1` and wpa_supplicant `2:2.11-7`.

This observation confirms that the second interface was enumerated, but the attempted second WLAN connection did not succeed. The journal error occurs during the NetworkManager/WPA-supplicant configuration sequence. Its root cause has not been identified, so it must not be attributed conclusively to the driver. No claim of two simultaneous independent WLAN connections is made.


## Latest runtime verification — 2026-12-06

The DKMS-installed `rtl8852au/1.18.0` module was checked after a reboot on Kali Linux Rolling 2026.3 with kernel `7.2.15+kali-amd64`.

### Observed interfaces

`iw dev` showed both interfaces under the same physical wireless device, `phy#0`:

- `wlan0` — managed mode
- `wlan1` — managed mode

Both interfaces reported the same wiphy number. A separate scan on each interface returned scan results.

### Runtime interface combinations

The runtime `iw list` output advertised:

```
valid interface combinations:
 * #{ managed, P2P-client } <= 2, #{ AP, P2P-GO } <= 1,
   total <= 2, #channels <= 1
```

This confirms that the loaded driver exposed the expected two-interface combination declaration at runtime.

### DKMS persistence after reboot

DKMS reported `rtl8852au/1.18.0` as installed for `7.2.15+kali-amd64`. The module path resolved to:

```
/lib/modules/7.2.15+kali-amd64/updates/dkms/8852au.ko.xz
```

After reboot, the loaded module's `srcversion` matched the installed DKMS module's `srcversion`. This confirms that the DKMS-installed module was the module loaded after reboot.

### What this proves — and what it does not

Confirmed by this update:

- Two managed interface names were exposed simultaneously under one PHY.
- Each interface independently returned scan results.
- The runtime interface-combination table advertised up to two managed/P2P-client interfaces, with a maximum total of two interfaces and one channel.
- The DKMS-installed module remained installed and loaded after reboot.

Not established by these observations:

- Two simultaneous independent WLAN connections.
- Sustained simultaneous traffic through both interfaces.
- Reliable operation of every advertised mode combination.
- Packet injection.

The project therefore documents successful DKMS persistence, two-interface enumeration, independent scan results, and the runtime combination declaration. It does not claim fully validated simultaneous dual-connection operation.

No private SSIDs, passwords, MAC addresses, or other personal network details are included.
