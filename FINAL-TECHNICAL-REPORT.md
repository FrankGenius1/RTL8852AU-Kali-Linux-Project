# Final Technical Report

## RTL8852AU Driver Investigation on Kali Linux

**Project repository:** [RTL8852AU-Kali-Linux-Project](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project)  
**Project owner:** FrankGenius1  
**Technical research, troubleshooting and documentation collaboration:** ChatGPT (OpenAI), under the personal collaboration name **Genius**, assigned by the project owner.  
**Report status:** Consolidated record of the project observations available at the time of writing. This is not a claim that every feature has passed a final repeatable test.

---

## 1. Project objective

The project investigates the installation, compatibility and practical capabilities of the TP-Link Archer TX20U Plus New (AX1800) USB Wi-Fi adapter, based on the Realtek RTL8852AU chipset, on Kali Linux.

The central goals were to:

- Build and load an RTL8852AU driver against a specific Kali Linux kernel.
- Verify USB-device recognition and driver-module installation.
- Investigate the appearance and use of multiple wireless interfaces (VIF).
- Examine monitor-mode capability and packet-injection testing as separate features.
- Keep the work reproducible and document results and limitations.

## 2. Test environment

| Component | Recorded value |
|---|---|
| Distribution | Kali Linux Rolling 2026.3 |
| Kernel | `7.2.15+kali-amd64` |
| Architecture | `x86_64` |
| Virtualization | Oracle VirtualBox |
| USB adapter | TP-Link Archer TX20U Plus New / AX1800 |
| USB ID | `2357:013f` |
| Chipset | Realtek RTL8852AU |
| Driver/module | `8852au` |

These results refer to this recorded environment. They should not be assumed to apply to other kernels, adapter revisions or build configurations without testing.

## 3. Driver source and installation record

The recorded source preparation used a source tree named `rtl8852au-1.18.0`.

The installed kernel module was recorded at:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

The module reported the version string:

```
v1.15.0.1-0-g487ee886.20210714
```

The source-tree designation and the installed module version string are different records; they are not presented as interchangeable version identifiers. The uploaded repository archive is package version `1.18.0`, while the recorded installed module reports `v1.15.0.1-0-g487ee886.20210714`. The available evidence does not yet prove that this archive produced that installed module.

The recorded source/build preparation included Linux 7.2 compatibility adjustments.

## 4. Recorded build configuration

The relevant recorded Makefile settings included:

- `CONFIG_RTL8852A=y`
- `CONFIG_USB_HCI=y`
- `CONFIG_CONCURRENT_MODE=n`
- `CONFIG_WIFI_MONITOR=y`
- `CONFIG_WIFI_6=y`

Other interface types such as PCI, SDIO and GSPI were disabled in the recorded configuration. Inspection of the uploaded archive confirmed that its Makefile also sets `CONFIG_CONCURRENT_MODE=n`; `include/drv_conf.h` consequently defaults `CONFIG_IFACE_NUMBER` to 1, and `ioctl_cfg80211.c` only advertises interface combinations when that count is at least 2.

**Configuration caveat:** The concurrent-mode setting was disabled in this recorded build configuration. The presence of multiple interface names during driver operation should not be interpreted as proof that every simultaneous VIF configuration or concurrent use case has been validated with this exact build.

## 5. USB recognition and module loading

The module was installed under the recorded kernel's extra-module directory. The recorded module aliases included the adapter's USB ID, `2357:p013f` (USB vendor/product ID: `2357:013f`).

The kernel log from the recorded installation showed the driver registering as a USB wireless interface driver. The out-of-tree module and module-verification messages were also noted during loading; these messages are part of the recorded environment and should be considered when assessing module trust and kernel security.

## 6. Wireless interface observations

During the recorded test, after attaching the USB adapter and loading the driver:

- Two wireless interface names, `wlan0` and `wlan1`, were observed.
- Both interfaces were reported in managed mode in that observation.
- A scan on `wlan1` returned wireless scan results.

These are concrete interface-detection and scan observations.

### What this does and does not demonstrate

Detecting two interface names demonstrates that two interfaces were exposed in that recorded driver state. A successful scan demonstrates that the observed scanning operation worked.

Those observations alone do not establish all of the following:

- Simultaneous operation of both interfaces under every supported mode combination.
- Reliable concurrent use over time.
- Successful monitor-mode operation under a final documented configuration.
- Successful packet injection under a final documented configuration.

Each feature needs its own practical test record, including the exact configuration and outcome.

## 7. Feature validation overview

| Test or feature | Recorded evidence | Status |
|---|---|---|
| Module installation in the recorded kernel | Module path and version were recorded | Confirmed in the recorded installation |
| USB adapter identification | USB ID `2357:013f` | Recorded |
| Driver recognition | Driver-registration observation in kernel log | Recorded |
| Two interface names | `wlan0` and `wlan1` observed | Observed |
| Managed-mode state | Both interfaces reported managed in the observation | Observed |
| Wireless scan on `wlan1` | Scan returned results | Successful in the recorded test |
| Full simultaneous VIF operation | No complete reproducible test record included here | Not yet conclusively documented |
| Monitor-mode practical test | No complete final test record included here | Not yet conclusively documented |
| Packet-injection practical test | No complete final test record included here | Not yet conclusively documented |

The statuses above are deliberately conservative. Driver configuration flags, interface detection and practical validation are distinct types of evidence.

## 8. Source archive inspection

The repository archive `rtl8852au-source-bundle.zip` was inspected directly. It contains 947 ZIP entries under `rtl8852au-1.18.0/`; its ZIP integrity test passed. The archive's internal firmware checksum matched the included firmware file. The uploaded file's Git blob SHA-1 also matched the GitHub repository object, confirming byte-for-byte identity with the stored archive.

The archive SHA-256 is `86d6196964b97721fdb85fe7259768635b3b80411c42f1368cee6f666eb2c760`. A clean extraction/build has not yet been performed. The relationship between this archive and the exact source tree used for the earlier installed module remains unconfirmed.

The archive's default concurrent-mode setting is disabled. A Makefile dry-run confirmed that passing `CONFIG_CONCURRENT_MODE=y` overrides the default and adds `-DCONFIG_CONCURRENT_MODE`; `drv_conf.h` then defaults `CONFIG_IFACE_NUMBER` to 2. The cfg80211 combination table advertises a maximum of two interfaces and one different channel. This is a static configuration finding only: no target-kernel build or hardware concurrency test has yet been performed. Therefore, the earlier observation of two interface names cannot be used as proof of simultaneous dual-interface operation. A separate, explicitly configured and reproducible test is required.

## 9. Project development approach

The investigation used a staged approach:

1. Identify the target USB adapter and kernel.
2. Prepare the driver source and build environment.
3. Install and load the module.
4. Observe the wireless interfaces.
5. Test scanning.
6. Investigate VIF/concurrent configuration.
7. Document monitor-mode and packet-injection results separately, when supported by a reproducible test.

This separation makes it easier to distinguish build success, driver recognition, interface exposure and actual feature performance.

## 10. Limitations and reproducibility

Results can vary depending on:

- Kernel version and kernel headers.
- Driver source revision and local modifications.
- Compile-time configuration.
- USB adapter revision and USB passthrough behaviour.
- VirtualBox configuration and host environment.
- Wireless regulatory settings and environment.

For future tests, record the kernel version, source revision, configuration, test conditions and outcome. Preserve logs and avoid changing several variables at once.

Wireless tests should be conducted only on equipment and networks owned by the tester or for which explicit authorization has been obtained.

## 11. Conclusion

The project has recorded a driver installation for the RTL8852AU adapter in the Kali Linux 2026.3 environment using kernel `7.2.15+kali-amd64`. The adapter was observed exposing two wireless interfaces, and scanning on `wlan1` was successful in a recorded test.

These observations represent meaningful progress in driver installation and interface investigation. The available record, however, does not establish complete simultaneous VIF operation, monitor-mode operation or packet injection as final, reproducibly validated capabilities for the exact configuration described in this report.

Further configuration-specific tests and documentation are required before those features can be classified as fully validated.

---

## Collaboration acknowledgement

This report was prepared as part of the project owner's technical collaboration with **ChatGPT (OpenAI)**, under the personal collaboration name **Genius**, assigned by the project owner.

The project and its findings are independently maintained by the repository owner. This acknowledgement does not imply official sponsorship, endorsement or ownership by OpenAI, Kali Linux, Realtek or TP-Link.


---

## 12. Addendum — concurrent-mode build and module load (2026-12-02)

This addendum records work completed after the earlier observations described above. It supersedes the earlier statements in this report that the concurrent-mode candidate build and installation were still pending.

The source tree used was `~/Desktop/RTL8852AU-GITHUB/rtl8852au-1.18.0`. The driver was built with:

```bash
make -j2 CONFIG_CONCURRENT_MODE=y
```

The build completed through module linking and BTF generation. The compiler command records included `-DCONFIG_CONCURRENT_MODE`, confirming that the concurrent-mode define was applied. Compiler warnings were emitted, including missing-prototype and enum-conversion warnings, but they did not prevent the module from being produced.

The resulting module was copied to:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

After `sudo depmod -a` and a system restart, `modinfo -n 8852au` resolved to that path and `lsmod` showed `8852au` loaded. The reported vermagic was `7.2.15+kali-amd64 SMP preempt mod_unload`. The module's embedded version string remained `v1.15.0.1-0-g487ee886.20210714`; this is distinct from the source package designation `1.18.0`.

The SHA-256 recorded for the newly built module was:

`71591e4f53d18fd073dccc30b10cca607cd7da0fbc1488c9663d01a2b988438d`

A backup of the previously installed module was retained at `~/Desktop/RTL8852AU-GITHUB/backup-current-driver/8852au-old.ko`.

### Updated validation status

| Item | Status |
|---|---|
| Concurrent-mode compile define | Confirmed in compiler command records |
| Module build | Completed |
| Module copied to kernel module directory | Completed |
| Module found after reboot | Confirmed |
| Module loaded after reboot | Confirmed by `lsmod` |
| Runtime interface-combination report from `iw list` | Not yet checked after this installation |
| Simultaneous operation of two interfaces with this build | Not yet re-tested |
| Monitor-mode stability and packet injection | Not established by this addendum |

The current evidence therefore confirms a successful concurrent-mode build, installation and module load. It does **not** yet prove practical simultaneous dual-interface operation. The earlier observations of `wlan0` and `wlan1` and a successful scan on `wlan1` remain historical observations and should not be conflated with a post-install concurrent-use test.
