# 00 · Homelab build

> **TL;DR:** *TODO: e.g. "Designed and built an isolated 4-VM lab network on KVM with an OPNsense firewall providing DHCP, DNS and routing."*

**Skills:** QEMU/KVM, virt-manager, OPNsense, IP addressing, network design · **Time spent:** — · **Date:** —

## Goal
Build a safe, isolated environment where I can break Windows and Linux systems on
purpose without touching my home network. It should cost nothing and fit in 7.6 GB of RAM.

## Lab tasks
- [ ] Check virtualization support: `lscpu | grep -i virt` and `ls /dev/kvm`
- [ ] Install `qemu-full libvirt virt-manager dnsmasq` and enable `libvirtd`
- [ ] Create the isolated network `lab-net` (no forwarding, no DHCP; OPNsense will provide DHCP)
- [ ] Install OPNsense with 2 NICs: WAN on `default` (NAT), LAN on `lab-net` at `10.10.10.1/24`, DHCP scope `.100–.199`
- [ ] Install Ubuntu Server 24.04 with static IP `10.10.10.20` (netplan) and SSH enabled
- [ ] Install Windows 11 Enterprise Eval (TPM emulated with `swtpm`, UEFI firmware)
- [ ] Install virtio guest drivers on Windows for disk and network
- [ ] Take baseline snapshots of all VMs: `base-clean`
- [ ] Run `scripts/bash/lab-net-check.sh` from Ubuntu
- [ ] Draw the final diagram (update `lab/lab-architecture.md`)

## Environment
See [Lab architecture](../lab/lab-architecture.md).

## Problems I hit while building
*Building a lab never goes perfectly. Document every snag (e.g. Windows 11 TPM
requirement, missing virtio network driver during install) as a mini ticket.*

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
