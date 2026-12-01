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
The original driver source archive still needs to be added as a release asset or repository upload after its exact file and contents are verified. Do not substitute an unrelated ZIP or backup archive.