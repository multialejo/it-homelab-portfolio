# IT Support Homelab Portfolio

Hands-on help-desk and IT support projects, built and broken on purpose in a
zero-cost virtual homelab. Every project is written up like a real support
ticket: **Symptom → Diagnosis → Root cause → Resolution → What I learned.**

🌐 **Portfolio site:** https://YOUR-GITHUB-USER.github.io/it-homelab-portfolio/
🇪🇸 Cada proyecto incluye un resumen en español.

## The lab

```mermaid
flowchart LR
    Internet((Internet)) --- NAT[Host NAT network]
    NAT --- OPN[OPNsense router<br/>DHCP · DNS · Firewall]
    OPN --- LAB[lab-net 10.10.10.0/24<br/>isolated]
    LAB --- WIN[Windows 11 client]
    LAB --- UBU[Ubuntu Server<br/>Docker · osTicket/GLPI]
    LAB --- DC[Windows Server 2022<br/>AD DS · DNS]
```

QEMU/KVM + virt-manager on Linux · Windows evaluation editions · all free software.

## Projects

| # | Project | Skills | Status |
|---|---|---|---|
| 00 | [Homelab build](docs/projects/00-homelab-build.md) | Virtualization, OPNsense, network design | ⬜ |
| 01 | [Broken boot & disk recovery](docs/projects/01-boot-disk-recovery.md) | diskpart, GPT/MBR, WinRE, bootrec, SFC, DISM | ⬜ |
| 02 | [Network & DNS troubleshooting](docs/projects/02-network-dns-troubleshooting.md) | TCP/IP, DHCP/APIPA, DNS, CLI diagnostics | ⬜ |
| 03 | [Packet analysis with Wireshark](docs/projects/03-wireshark-packet-analysis.md) | DHCP DORA, ARP, DNS, TCP handshake | ⬜ |
| 04 | [User provisioning & hardening](docs/projects/04-user-provisioning-hardening.md) | GPO, NTFS/share permissions, Linux users, ufw | ⬜ |
| 05 | [Active Directory mini-domain](docs/projects/05-active-directory.md) | AD DS, OUs, GPOs, PowerShell automation | ⬜ |
| 06 | [Sluggish PC & malware cleanup](docs/projects/06-sluggish-pc-malware-cleanup.md) | Task Manager, Event Viewer, persistence, Defender | ⬜ |
| 07 | [Help-desk ticketing & knowledge base](docs/projects/07-helpdesk-ticketing.md) | osTicket/GLPI, Docker, SLAs, end-user docs | ⬜ |

## Repo layout

| Path | Contents |
|---|---|
| `docs/` | Portfolio site (MkDocs Material, EN + ES) |
| `templates/` | Write-up, logbook and ticket templates |
| `scripts/` | PowerShell and Bash tools built during the projects |
| `career/` | Resume bullets, LinkedIn copy, interview stories |
| `ROADMAP.md` | 4-week plan and progress checklist |

## Preview the site locally

```bash
uv venv && source .venv/bin/activate
uv pip install -r requirements.txt
mkdocs serve        # http://127.0.0.1:8000
```

---

*Windows software in this lab uses Microsoft's free evaluation editions, for learning
only. All "malware" in project 06 is harmless simulation inside an isolated VM.*
