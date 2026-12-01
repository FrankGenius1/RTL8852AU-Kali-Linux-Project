# Dual-interface observations (RTL8852AU)

## Scope
This page records observations from the Kali Linux 2026.3 / Linux 7.2.15+kali-amd64 test environment using a TP-Link Archer TX20U Plus New (USB ID 2357:013f, RTL8852AU).

## Recorded observations
- The driver module was loaded and the adapter was recognized.
- Two WLAN interfaces, `wlan0` and `wlan1`, were observed in the environment.
- NetworkManager recognized the interfaces.
- A scan performed on `wlan1` returned scan results.

## What these observations do—and do not—establish
The observations document interface enumeration and a successful scan. They are not, by themselves, proof of simultaneous independent operation in every interface-mode combination, sustained throughput, monitor-mode stability, or packet-injection functionality. Those capabilities require separate reproducible tests and should be reported only when results are recorded.

## Environment
- Distribution: Kali Linux Rolling 2026.3
- Kernel: 7.2.15+kali-amd64
- Adapter: TP-Link Archer TX20U Plus New
- USB ID: 2357:013f
- Driver module: 8852au

## Reproducibility
Please report the adapter model and USB ID, kernel version, driver revision, interface listing, and the exact test performed. Avoid publishing personal network details or captures containing identifiable information.
