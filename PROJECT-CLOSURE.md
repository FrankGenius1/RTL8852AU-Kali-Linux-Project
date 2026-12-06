# Project Closure — RTL8852AU Kali Linux Project

**Status date:** 2026-12-06  
**Repository:** [FrankGenius1/RTL8852AU-Kali-Linux-Project](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project)  
**Latest release:** [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0)

## 1. Achieved

- Built the RTL8852AU driver from the project's 1.18.0 source tree with the concurrent-interface configuration enabled.
- Installed the module through DKMS for Kali kernel `7.2.15+kali-amd64` on x86_64.
- Verified after reboot that DKMS still reports the module as installed and that the loaded module's source version matches the installed module.
- Verified that `wlan0` and `wlan1` are present under the same `phy#0`, both in managed mode.
- Ran separate scan checks on both interfaces; each returned scan results.
- Confirmed that the driver's runtime interface-combination declaration advertises up to two managed/P2P-client interfaces, up to one AP/P2P-GO interface, two interfaces total, and one channel.
- Published release v0.2.0, including `8852au-build-2026-12-06.ko`.
- Updated the README, build/install guide, compatibility notes, technical report, dual-interface observations, repository contents, and project status.

## 2. Tested binary scope

The prebuilt `.ko` asset in v0.2.0 is specific to the tested environment:

- Kernel: `7.2.15+kali-amd64`
- Architecture: `x86_64`

For other kernels or architectures, use the source/DKMS installation path described in [BUILD-AND-INSTALL.md](BUILD-AND-INSTALL.md). Check the active kernel and existing driver installation before replacing any module.

## 3. Limitations — not demonstrated

The checks above do **not** establish:

- Two independent WLAN connections operating simultaneously.
- Sustained simultaneous traffic over both interfaces.
- Reliable monitor-mode operation.
- Successful packet injection.

The interface-combination declaration is a capability advertised by the driver; it is not, by itself, proof of those real-world behaviors. No claim is made that these items have been validated.

## 4. Remaining optional work

- Reproducibility check: build from a clean extraction of the published source bundle and compare it with the documented build.
- Additional practical tests may be performed later if desired and with suitable test equipment. They are not required to preserve the current verified project state.

## 5. Maintenance guidance

- Keep the v0.2.0 release and its kernel/architecture limitation clearly documented.
- Do not replace the published binary or change driver configuration without a new build and verification.
- Keep future test results separate from historical observations and state clearly what was actually tested.

**Project status:** The v0.2.0 milestone is published and the documented results are limited to the checks listed above. Further validation is optional follow-up work.
