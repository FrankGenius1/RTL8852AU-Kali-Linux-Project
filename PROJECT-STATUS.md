# RTL8852AU Kali Linux Project — Status

## Test environment
- Kali Linux Rolling 2026.3
- Kernel: `7.2.15+kali-amd64` (x86_64)
- Adapter: TP-Link Archer TX20U Plus New
- USB ID: `2357:013f`
- Module: `8852au`

## Recorded result
The adapter was recognized and two WLAN interfaces (`wlan0` and `wlan1`) were observed. NetworkManager recognized the interfaces, and a scan on `wlan1` returned scan results.

## Evidence limits
This status records interface enumeration and scan observations. It does not claim proof of all concurrent interface combinations, sustained simultaneous operation, monitor-mode stability, or packet injection. Those need separate, reproducible tests.

See [Dual-interface observations](DUAL-INTERFACE-OBSERVATIONS.md) for details.

## Source archive
The repository currently contains `rtl8852au-source-bundle.zip` (approximately 11.25 MB). Its exact contents and relationship to the source tree used for the recorded test have not yet been verified. It is linked from the README, but is not attached to release v0.1.0 as a binary release asset. Do not describe it as the final tested source until its contents, version and checksum have been checked.