# 04 · User provisioning & workstation hardening

> **TL;DR:** *TODO: e.g. "Provisioned standard and admin accounts on Windows and Linux, enforced password and lockout policies, blocked USB storage for standard users, and tested share vs NTFS permission conflicts."*

**Skills:** lusrmgr, gpedit.msc, secpol.msc, NTFS and share permissions, least privilege, useradd/usermod, chown/chmod, systemctl, ufw · **Time spent:** — · **Date:** —

## Goal
New-hire onboarding: create accounts with only the access they need and lock down the workstation.

## Lab tasks
**Windows (WIN11-CL01)**
- [ ] Create `jdoe` (standard user) and `it-admin` (administrator)
- [ ] `secpol.msc`: password length ≥ 12, complexity on, lockout after 5 attempts for 15 min
- [ ] Trigger a lockout on purpose; find **Event ID 4740** / **4625** in Event Viewer
- [ ] `gpedit.msc`: deny all access to removable storage
- [ ] Create a `Finance` share. Grant *Share: Everyone Full Control* and *NTFS: jdoe Read*, test from another account, and record that the more restrictive permission wins
- [ ] Repeat with the permissions reversed

**Linux (UBU-SRV01)**
- [ ] `useradd -m -s /bin/bash`, `usermod -aG`, `passwd -l` / `-u`, `chage -l`
- [ ] Shared folder: `chown root:finance`, `chmod 750` and `2770` (setgid). Test as each user
- [ ] `systemctl status|stop|enable` a service; read logs with `journalctl -u`
- [ ] `ufw default deny incoming`, allow only SSH from `10.10.10.0/24`

## Windows vs Linux permission models
| Concept | Windows | Linux |
|---|---|---|
| Admin rights | Administrators group / UAC | sudo / wheel group |
| File permissions | NTFS ACLs | owner/group/other rwx (+ ACLs) |
| Network share | Share permissions | Samba / NFS config |
| Policy | Group Policy | PAM, /etc/login.defs, sudoers |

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
