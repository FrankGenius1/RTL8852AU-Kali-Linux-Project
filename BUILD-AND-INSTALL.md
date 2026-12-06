# Build and installation notes

This guide records the build procedure used for the TP-Link Archer TX20U Plus New (RTL8852AU) investigation on Kali Linux Rolling 2026.3.

## Recorded environment

- Kernel: `7.2.15+kali-amd64`
- Architecture: `x86_64`
- USB ID: `2357:013f`
- Kernel module: `8852au`
- Source tree directory: `rtl8852au-1.18.0`

These commands describe the recorded environment. Re-check the running kernel and install its matching kernel headers before building on another system.

## Build with concurrent mode enabled

From the root of the extracted source tree, run:

```bash
make -j2 CONFIG_CONCURRENT_MODE=y
```

The source archive's Makefile default is `CONFIG_CONCURRENT_MODE=n`. The explicit command-line override is important: the successful 2026-12-02 build's compiler command records included `-DCONFIG_CONCURRENT_MODE`.

**Source-version distinction:** The downloadable `rtl8852au-source-bundle.zip` is an unchanged archive whose Makefile default remains `n`. The repository's top-level source Makefile now has the default set to `y`; the one-line patch is retained for applying the same change to a clean copy of the original source archive. See [SOURCE-CONCURRENT-MODE-CHANGE.md](SOURCE-CONCURRENT-MODE-CHANGE.md). The explicit build command above is intentionally retained so the requested setting is clear and reproducible with either source version. The updated repository Makefile default has not yet been used for a new build or hardware-tested.

The recorded build completed through module linking and BTF generation. It emitted non-fatal compiler warnings, including missing-prototype and enum-conversion warnings. A successful build does not by itself prove simultaneous operation of two interfaces.

## Optional prebuilt module download — Release v0.2.0

Release [v0.2.0](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/tag/v0.2.0) includes the prebuilt module [8852au-build-2026-12-06.ko](https://github.com/FrankGenius1/RTL8852AU-Kali-Linux-Project/releases/download/v0.2.0/8852au-build-2026-12-06.ko).

**Compatibility:** This binary is intended only for the recorded Kali kernel `7.2.15+kali-amd64` on `x86_64`. It is not a universal module for other kernel versions. Check the running kernel before using it:

```bash
uname -r
uname -m
```

Only continue if the output is exactly `7.2.15+kali-amd64` and `x86_64`. Download the asset from the release page, then, from the directory containing the downloaded file, install it with:

```bash
sudo install -D -m 0644 8852au-build-2026-12-06.ko /lib/modules/$(uname -r)/extra/8852au.ko
sudo depmod -a
```

Restart Kali and verify the module using the commands in the verification section below. Do not use this prebuilt module as an update on top of an existing DKMS installation without first checking which module path and package are active. For other kernels, use the source build or DKMS procedure instead.

## Install the module

The following commands install the built module for the currently running kernel:

```bash
sudo install -D -m 0644 8852au.ko /lib/modules/$(uname -r)/extra/8852au.ko
sudo depmod -a
```

Restart Kali so that the kernel loads the newly installed module rather than a copy that may already be resident in memory.

## Optional DKMS installation

The repository also includes `dkms.conf`, `dkms-install.sh`, and `dkms-remove.sh`. The DKMS build configuration explicitly uses two build jobs and passes `CONFIG_CONCURRENT_MODE=y`; it does not depend on the Makefile default.

Use the DKMS route **instead of** the manual module-copy procedure above, not on top of an already installed copy of the same module.

Before installation, confirm that the matching kernel headers are installed and check the current DKMS registrations:

```bash
dkms status
```

The installer supports a non-mutating command preview:

```bash
sudo ./dkms-install.sh --dry-run
```

If the preview is appropriate and the source path `/usr/src/rtl8852au-1.18.0` does not already exist, run:

```bash
sudo ./dkms-install.sh
```

The script copies the source into `/usr/src/rtl8852au-1.18.0`, then runs DKMS add, build, and install, followed by `depmod` and a module load attempt. It deliberately stops if that source path already exists; it does not automatically delete an earlier DKMS registration or source tree. Preserve existing driver files before resolving such a conflict.

The included removal script can remove **all registered DKMS versions** of this package and attempt to unload the module. Do not use it as a routine update command.

## Verify the module

After restarting, check:

```bash
modinfo -n 8852au
modinfo 8852au | grep -E '^(filename|version|vermagic):'
lsmod | grep 8852au
```

For the recorded installation, the module path was:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

The reported embedded version string was `v1.15.0.1-0-g487ee886.20210714`. This differs from the source directory/package designation `1.18.0`; these identifiers should not be treated as interchangeable.

The SHA-256 recorded for the built module was:

```
71591e4f53d18fd073dccc30b10cca607cd7da0fbc1488c9663d01a2b988438d
```

## Feature-validation status

The build configuration and successful module installation/load were confirmed in the recorded environment.

The following still require separate practical evidence:
- The runtime `iw list` output advertises the expected interface combinations.
- Two interfaces can be operated simultaneously.
- Monitor mode is stable in the intended configuration.
- Packet injection works in a controlled, authorized test.

Do not infer these capabilities solely from the compile flag, module load, or appearance of interface names.


## Confirmed DKMS installation — 2026-12-06

The following records the successful DKMS route on the project test system (Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`). It supplements the general installation procedure above.

The DKMS build configuration was set to pass the target kernel version, enable concurrent mode explicitly, and limit compilation to two jobs:

```make
MAKE="'make' -j2 KVER=$kernelver CONFIG_CONCURRENT_MODE=y"
```

The package was installed with:

```bash
sudo dkms install -m rtl8852au -v 1.18.0 --force
```

DKMS archived the pre-existing module and installed the DKMS-built module at:

```
/lib/modules/7.2.15+kali-amd64/updates/dkms/8852au.ko.xz
```

After reboot, `dkms status` continued to report `rtl8852au/1.18.0` as installed for `7.2.15+kali-amd64`. The module was loaded, and its loaded `srcversion` matched the `srcversion` reported for the installed DKMS module.

**Important:** `--force` was used in this recorded installation because a pre-existing module was present. It is not a routine update option; inspect existing DKMS registrations and preserve the current module before using it on another system.

## Updated feature-validation status — 2026-12-06

The following runtime checks have now been completed for the DKMS-installed module:

- `iw dev` showed `wlan0` and `wlan1` in managed mode under the same `phy#0`.
- A separate scan on each interface returned results.
- `iw list` advertised up to two managed/P2P-client interfaces, up to one AP/P2P-GO interface, a maximum total of two interfaces, and one channel.

These checks confirm two-interface enumeration, independent scan results, and the runtime interface-combination declaration. They do **not** establish two simultaneous independent WLAN connections or sustained concurrent traffic. Monitor-mode stability and packet injection remain unvalidated. See [DUAL-INTERFACE-OBSERVATIONS.md](DUAL-INTERFACE-OBSERVATIONS.md).

The embedded module version string remains `v1.15.0.1-0-g487ee886.20210714`; it is not the same identifier as the DKMS/source package version `1.18.0`.
