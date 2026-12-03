# 02 · Network & DNS troubleshooting

> **TL;DR:** *TODO: e.g. "Reproduced and fixed 6 common connectivity faults (APIPA, wrong mask, wrong gateway, bad DNS, hosts-file hijack, blocked port) using only built-in CLI tools."*

**Skills:** TCP/IP, subnetting, DHCP, APIPA, DNS, hosts file, ping, tracert/traceroute, ipconfig, nslookup, dig, netstat/ss, firewalls · **Time spent:** — · **Date:** —

## Goal / Symptom
"I can't get on the internet" is the most common help-desk ticket. In this project I
cause each underlying fault on purpose and record what it looks like from the user's side.

## Lab tasks: one mini-incident per fault
| # | Fault I inject | Where | What the user sees | Tool that reveals it |
|---|---|---|---|---|
| 1 | DHCP service stopped | OPNsense | | `ipconfig /all` → 169.254.x.x |
| 2 | Wrong subnet mask (/16 or /28) | Windows static IP | | |
| 3 | Wrong / missing default gateway | Windows static IP | | `tracert` |
| 4 | Bad DNS server (e.g. 10.10.10.99) | Windows NIC | "Internet down", but `ping 1.1.1.1` works | `nslookup` |
| 5 | Hosts-file redirect of a domain | `C:\Windows\System32\drivers\etc\hosts`, `/etc/hosts` | | `ipconfig /displaydns`, `getent hosts` |
| 6 | Port blocked (e.g. SSH 22, HTTP 80) | `ufw` on Ubuntu / OPNsense rule | Ping works, app doesn't | `Test-NetConnection -Port`, `ss -tuln` |

- [ ] Fill the "What the user sees" column with exact error text
- [ ] Use `ipconfig /flushdns` and `resolvectl flush-caches` and explain when each is needed
- [ ] Write the troubleshooting flow I'd follow on a call (bottom-up through the OSI model)

## Environment
WIN11-CL01, UBU-SRV01, OPN-RTR01 on `lab-net`.

## My connectivity troubleshooting flowchart
```mermaid
flowchart TD
    A[User: no internet] --> B{ipconfig: valid IP?}
    B -- 169.254.x.x --> C[DHCP problem]
    B -- yes --> D{ping gateway?}
    D -- no --> E[Mask / gateway / cable / VLAN]
    D -- yes --> F{ping 1.1.1.1?}
    F -- no --> G[Router / firewall / upstream]
    F -- yes --> H{nslookup name?}
    H -- no --> I[DNS server / hosts file]
    H -- yes --> J[App, proxy or port issue]
```

## Diagnostic steps
1. *TODO*
   ```text
   paste trimmed command output here
   ```

## Root cause
*TODO*

## Resolution
*TODO, including how I verified the fix.*

## What surprised me / what I'd do differently
*TODO*

## How this maps to real help-desk work
*TODO*

## Resume bullet
- *TODO*
