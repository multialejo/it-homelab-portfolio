# Roadmap — 4 weeks, full time

Rule: **take a VM snapshot before every lab** and write a raw logbook entry
(`templates/logbook-entry.md`) the same day. Polish later.

RAM rule (7.6 GB host): max 3 VMs at once, close the browser during labs.
AD week: run Windows Server on the Windows PC (VirtualBox, bridged) if needed.

## Week 1 — Foundation + first labs
- [ ] Day 1: Install QEMU/KVM + virt-manager, enable libvirtd, add user to `libvirt` group
- [ ] Day 1: Download ISOs — OPNsense, Ubuntu Server 24.04, Windows 11 Enterprise Eval, Windows Server 2022 Eval
- [ ] Day 1: Create GitHub repo `it-homelab-portfolio`, push, enable Pages (Source: GitHub Actions)
- [ ] Day 2: Create isolated `lab-net`, install OPNsense, Ubuntu Server, Windows 11 → **Project 00**
- [ ] Day 3: **Project 01** — diskpart/GPT, break boot, repair from WinRE
- [ ] Day 4–5: **Project 02** — static vs DHCP, APIPA, bad mask/gateway, hosts file, DNS, firewall blocks

## Week 2 — Packets, hardening, cleanup
- [ ] Day 6–7: **Project 03** — Wireshark captures (DHCP, ARP, DNS, TCP, blocked port)
- [ ] Day 8–9: **Project 04** — gpedit/secpol, USB block, share vs NTFS, Linux users/perms/ufw
- [ ] Day 10: **Project 06** — sluggish PC + simulated malware persistence cleanup

## Week 3 — Active Directory + ticketing
- [ ] Day 11: Install Windows Server 2022, promote to DC (`lab.local`), DNS
- [ ] Day 12: OUs, users, groups, join Windows 11 to the domain
- [ ] Day 13: GPOs (drive map, password policy, wallpaper), password reset + unlock drills
- [ ] Day 14: `scripts/powershell/New-BulkADUsers.ps1` from CSV → **Project 05**
- [ ] Day 15: Docker + osTicket (or GLPI) on Ubuntu Server → **Project 07** setup

## Week 4 — Ship it
- [ ] Day 16: Log every incident from projects 01–06 as tickets; write 5 KB articles in `docs/kb/`
- [ ] Day 17–18: Polish write-ups, screenshots, Spanish summaries; record 2–3 demo videos (OBS, ≤2 min)
- [ ] Day 19: Fill `career/resume-bullets.md`, update resume
- [ ] Day 20: Update LinkedIn (`career/linkedin.md`), publish launch post

## Stretch (only if time remains)
- [ ] Uptime Kuma monitoring the lab
- [ ] AdGuard Home DNS filtering
- [ ] Remote support via RDP/SSH over Tailscale (free tier)
- [ ] `sysinfo` diagnostic script (PowerShell + Bash)

## Definition of done (per project)
- [ ] Goal, environment, steps, root cause, resolution filled in
- [ ] ≥1 screenshot or command output, personal data redacted
- [ ] "What surprised me / what I'd do differently" line
- [ ] Spanish summary (`.es.md`)
- [ ] Resume bullet in `career/resume-bullets.md`
- [ ] Ticket logged in the help-desk system (after Project 07 exists)
