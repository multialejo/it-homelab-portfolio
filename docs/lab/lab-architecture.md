# Lab architecture

The lab costs nothing. It uses free software and Microsoft's evaluation editions, and
runs on two ordinary PCs.

```mermaid
flowchart LR
    Internet((Internet)) --- NAT[Host NAT network<br/>virbr0]
    NAT --- OPN[OPNsense router<br/>WAN: DHCP from NAT<br/>LAN: 10.10.10.1]
    OPN --- LAB[lab-net 10.10.10.0/24<br/>isolated, no host access]
    LAB --- WIN[WIN11-CL01<br/>Windows 11 Ent Eval<br/>DHCP]
    LAB --- UBU[UBU-SRV01<br/>Ubuntu Server 24.04<br/>10.10.10.20]
    LAB --- DC[DC01<br/>Windows Server 2022 Eval<br/>10.10.10.10]
```

## Hosts

| Machine | Role | Hypervisor |
|---|---|---|
| Linux PC (4 cores, 7.6 GB RAM) | Primary lab host | QEMU/KVM + virt-manager |
| Windows PC (Core i3, 8 GB RAM) | Overflow host (DC01 during the AD week) | VirtualBox, bridged |

## Virtual machines

| VM | OS | vCPU | RAM | Disk | IP |
|---|---|---|---|---|---|
| OPN-RTR01 | OPNsense | 1 | 1 GB | 16 GB | 10.10.10.1 |
| UBU-SRV01 | Ubuntu Server 24.04 | 1 | 1.5 GB | 20 GB | 10.10.10.20 (static) |
| WIN11-CL01 | Windows 11 Enterprise Eval | 2 | 3 GB | 64 GB | DHCP |
| DC01 | Windows Server 2022 Eval | 2 | 2 GB | 40 GB | 10.10.10.10 (static) |

DHCP scope on OPNsense: `10.10.10.100–10.10.10.199`.

## Conventions

- **Snapshot naming:** `pre-NN-short-description`, e.g. `pre-01-break-boot`
- **Hostnames:** `ROLE-TYPENN`
- **Domain (Project 05):** `lab.local`
- **RAM rule:** no more than 3 VMs running at once on the Linux host
