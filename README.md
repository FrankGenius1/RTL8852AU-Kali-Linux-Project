# RTL8852AU-Kali-Linux-Project

![Kali Linux](https://img.shields.io/badge/platform-Kali_Linux-557C94?logo=kalilinux&logoColor=white) ![Kernel](https://img.shields.io/badge/kernel-7.2.15-525252) ![Chipset](https://img.shields.io/badge/chipset-RTL8852AU-blue) ![Status](https://img.shields.io/badge/project-technical_testing-orange)

![RTL8852AU project banner](assets/images/a_collage_style_promotional_computer_graphics_imag.png)

Development, compatibility testing and technical documentation for the TP-Link Archer TX20U Plus New (AX1800) USB Wi-Fi adapter using the Realtek RTL8852AU chipset on Kali Linux.

The project focuses on Linux kernel compatibility, driver build and installation, multiple virtual wireless interfaces (VIF), monitor mode and packet-injection testing.

> **Image note:** The graphics in this repository are illustrative. They are not test evidence and do not establish feature support. Practical results are documented separately.

## Contents

- [Project collaboration](#project-collaboration)
- [Project visual overview](#project-visual-overview)
- [Hardware and test environment](#hardware-and-test-environment)
- [Current recorded driver state](#current-recorded-driver-state)
- [Interface and feature testing](#interface-and-feature-testing)
- [Build and installation](#build-and-installation)
- [Linux 7.2 compatibility](#linux-72-compatibility)
- [Project goals](#project-goals)
- [Reproducibility and safety notes](#reproducibility-and-safety-notes)
- [Build and installation guide](#build-and-installation-guide)
- [Documentation](#documentation)
- [Disclaimer](#disclaimer)


## Project gallery

<p align="center">
  <img src="assets/images/a_collage_style_promotional_computer_graphics_imag.png" width="90%" alt="RTL8852AU project overview">
</p>

<p align="center">
  <img src="assets/images/a_polished_high_contrast_cyber_tech_themed_colla.png" width="45%" alt="RTL8852AU cyber tech illustration">
  <img src="assets/images/a_polished_tech_themed_collage_poster_in_dark_blue.png" width="45%" alt="RTL8852AU technical poster">
</p>

## Project snapshot

| Area | Snapshot |
|---|---|
| <strong>Target adapter</strong> | TP-Link Archer TX20U Plus New (AX1800), USB ID `2357:013f` |
| <strong>Target system</strong> | Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64` |
| <strong>Recorded observations</strong> | Driver loaded; two interfaces observed; scan on `wlan1` successful |
| <strong>Remaining validation</strong> | Full concurrent VIF behaviour, monitor mode and packet injection |


## Project collaboration

Maintained by **FrankGenius1**, with AI-assisted research, troubleshooting and documentation support from **ChatGPT (OpenAI)**, under the personal collaboration name **Genius**, assigned by the project owner.

This wording describes the project's collaboration workflow; it does not imply that OpenAI owns, sponsors or officially endorses this repository.

## Project visual overview

![Project overview illustration](assets/images/a_polished_high_contrast_cyber_tech_themed_colla.png)

## Hardware and test environment

| Item | Recorded configuration |
|---|---|
| Wi-Fi adapter | TP-Link Archer TX20U Plus New / AX1800 |
| USB vendor:product ID | `2357:013f` |
| Chipset / driver family | Realtek RTL8852AU / `8852au` |
| Operating system | Kali Linux Rolling 2026.3 |
| Kernel used for the latest recorded tests | `7.2.15+kali-amd64` |
| Architecture | `x86_64` |
| Virtualization | Oracle VirtualBox |

The adapter is a USB device. Results may depend on the exact adapter revision, kernel headers, driver source revision, build configuration and VirtualBox USB passthrough.

## Current recorded driver state

The latest recorded installation placed the module at:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

The installed module reported this version string:

```
v1.15.0.1-0-g487ee886.20210714
```

The source tree used for the latest recorded build preparation was `rtl8852au-1.18.0`. The source-tree version and installed module version are recorded separately and should not be assumed to be identical.

The tested build configuration included:

- RTL8852A enabled
- USB host interface enabled
- Concurrent mode disabled in the recorded Makefile configuration
- Wi-Fi monitor support enabled
- Wi-Fi 6 support enabled
- Linux 7.2 compatibility adjustments in the Makefile/source preparation

## Interface and feature testing

![Illustrative VIF two-interface diagram](assets/images/a_polished_tech_themed_collage_poster_in_dark_blue.png)

The following observations have been recorded during the project:

- After loading the driver with the USB adapter attached, two wireless interfaces, `wlan0` and `wlan1`, were detected.
- Both interfaces were reported in managed mode in the recorded test.
- A wireless scan on `wlan1` returned scan results.

**Important:** Seeing two interface names is not, by itself, proof that all simultaneous VIF combinations work correctly. Full concurrent operation, monitor-mode behaviour and packet injection must be documented against their own test results, including the exact driver build and configuration used.

### Feature validation status

| Feature | Recorded status |
|---|---|
| Driver module present for kernel 7.2.15 | Confirmed in the recorded installation |
| USB ID alias for `2357:013f` | Present in the recorded module |
| Two wireless interfaces detected | Observed |
| Scan on `wlan1` | Successful in a recorded test |
| Full simultaneous VIF/concurrent operation | Requires final, configuration-specific validation |
| Monitor mode | Requires documented practical validation |
| Packet injection | Requires documented practical validation |

This table will be updated as further tests are completed. No feature is described as fully supported solely because a driver option is enabled or an interface appears.

## Build and installation

The project documents the driver preparation and installation workflow, along with the recorded environment and verification checks. The exact source revision and configuration matter when reproducing results.

![Illustrative build and installation graphic](assets/images/a_polished_high_contrast_cyber_tech_themed_colla.png)

## Linux 7.2 compatibility

Compatibility work was recorded for the Linux 7.2 kernel series. The notes distinguish source-preparation adjustments from confirmed runtime feature support.

![Illustrative Linux 7.2 compatibility graphic](assets/images/a_polished_tech_themed_collage_poster_in_dark_blue.png)

## Project goals

1. Maintain a reproducible driver build for the target Kali Linux kernel.
2. Verify correct binding of the TP-Link USB adapter to the RTL8852AU driver.
3. Investigate and validate two-interface VIF/concurrent operation.
4. Test monitor mode separately from managed mode.
5. Test packet injection separately and record the method and result.
6. Preserve build logs, configuration details and known limitations.
7. Publish clear, reproducible technical documentation.

## Reproducibility and safety notes

- Record `uname -r`, adapter USB ID, driver source revision and build configuration with every test.
- Keep the original source and build logs before changing driver configuration.
- Change one variable at a time and verify the result before proceeding.
- Wireless testing must be performed only on networks and devices that the tester owns or has explicit permission to assess.
- Do not assume that results from one kernel or adapter revision apply to another.

## Build and installation guide

> **Scope:** The following is a general reproducible workflow for the prepared RTL8852AU source tree. It is not presented as a verbatim command log from the original build. Review the source tree's own instructions before running installation commands. The recorded source tree was `rtl8852au-1.18.0`; the recorded installed module version was separately identified as `v1.15.0.1-0-g487ee886.20210714`.

### 1. Confirm the kernel

```bash
uname -r
uname -m
```

The recorded target environment was Kali Linux Rolling 2026.3, kernel `7.2.15+kali-amd64`, architecture `x86_64`.

### 2. Install build prerequisites

Refresh package metadata and install the compiler/build tools and matching kernel headers:

```bash
sudo apt update
sudo apt install build-essential linux-headers-$(uname -r)
```

### 3. Prepare the source tree

Extract the project source archive and enter the driver source directory. In the recorded preparation, the source directory was:

```
rtl8852au-1.18.0
```

Use the source tree's README and Makefile to review configuration options before building.

### 4. Review configuration and build

The recorded configuration included RTL8852A and USB support, monitor-support and Wi-Fi 6 options, with concurrent mode disabled. Linux 7.2 compatibility adjustments were also recorded.

Build instructions can vary by source revision. Follow the build target documented in the source tree; do not assume commands from a different RTL8852AU fork or revision are interchangeable.

### 5. Install and refresh module information

Use the installation procedure documented by the exact source revision. If the module is installed manually, ensure it is placed for the running kernel and refresh module dependency information as appropriate. Installation details should be recorded alongside the build.

### 6. Verify the installed driver

After installation, record and check the results:

```bash
uname -r
lsmod | grep 8852au
modinfo 8852au
```

With the USB adapter attached, also verify device recognition and interface detection. The project's recorded installation used the module path:

```
/lib/modules/7.2.15+kali-amd64/extra/8852au.ko
```

### 7. Record test results

Record the kernel, source revision, configuration, module version and actual results for interface detection, scanning and each separately tested feature. Two interface names alone do not establish full concurrent operation.

## Documentation

- [Final Technical Report](FINAL-TECHNICAL-REPORT.md) — consolidated technical record, environment, driver configuration, interface observations, validation status and limitations.
- [Linux 7.2 Compatibility Notes](LINUX-7.2-COMPATIBILITY.md) — summary of recorded source-preparation compatibility adjustments and verification limits.
- [Image asset guide](assets/images/README.md) — planned graphics and image usage notes.

Additional chapters, test logs and build instructions will be added as they are reviewed and verified.

## Disclaimer

This is an independent community/owner-maintained technical project. TP-Link and Realtek names are used only to identify the hardware and chipset. This repository is not affiliated with or endorsed by TP-Link, Realtek, Kali Linux or OpenAI.
