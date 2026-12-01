# RTL8852AU-Kali-Linux-Project

Development, compatibility testing and technical documentation for the TP-Link Archer TX20U Plus New (AX1800) USB Wi-Fi adapter using the Realtek RTL8852AU chipset on Kali Linux.

The project focuses on Linux kernel compatibility, driver build and installation, multiple virtual wireless interfaces (VIF), monitor mode and packet-injection testing.

## Project collaboration

Maintained by **FrankGenius1**, with AI-assisted research, troubleshooting and documentation support from **ChatGPT (OpenAI)**, under the personal collaboration name **Genius**, assigned by the project owner.

This wording describes the project's collaboration workflow; it does not imply that OpenAI owns, sponsors or officially endorses this repository.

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

## Documentation

- [Final Technical Report](FINAL-TECHNICAL-REPORT.md) — consolidated technical record, environment, driver configuration, interface observations, validation status and limitations.

Additional chapters, test logs and build instructions will be added as they are reviewed and verified.

## Disclaimer

This is an independent community/owner-maintained technical project. TP-Link and Realtek names are used only to identify the hardware and chipset. This repository is not affiliated with or endorsed by TP-Link, Realtek, Kali Linux or OpenAI.
