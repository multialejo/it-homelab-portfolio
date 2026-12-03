# 05 · Active Directory mini-domain

> **TL;DR:** *TODO: e.g. "Built a Windows Server 2022 domain (lab.local), joined a Windows 11 client, managed users through OUs and GPOs, and wrote a PowerShell script that onboards users from a CSV."*

**Skills:** AD DS, DNS, ADUC, OUs, security groups, GPMC, domain join, password reset and unlock, PowerShell (ActiveDirectory module) · **Time spent:** — · **Date:** —

## Goal
Copy the setup a small office uses and practise the tickets help desks handle most
often: password resets, account lockouts, "I can't see the shared drive", and new-hire onboarding.

## Lab tasks
- [ ] Install Windows Server 2022 Eval (DC01, static `10.10.10.10`). Install the **AD DS** role and promote it to a new forest `lab.local`
- [ ] Point WIN11-CL01's DNS to `10.10.10.10` (the domain join fails without this. Record what the error looks like)
- [ ] Create OUs: `LAB Users > Sales, Finance, IT`, `LAB Computers`
- [ ] Join WIN11-CL01 to the domain and move it into `LAB Computers`
- [ ] GPOs: map drive `S:` to `\\DC01\Shared` (by group), set a desktop wallpaper, password policy (Default Domain Policy)
- [ ] Verify with `gpupdate /force` and `gpresult /r`
- [ ] **Help-desk drills:** reset a password with "must change at next logon", unlock a locked-out account, disable a leaver's account, find a user's last logon
- [ ] Run `scripts/powershell/New-BulkADUsers.ps1` with `scripts/powershell/users.csv`; time it against creating users by hand

## Environment
DC01 runs on *TODO: Linux KVM host or the Windows PC (VirtualBox, bridged)*.

## PowerShell I use for common tickets
```powershell
# Unlock + reset password
Unlock-ADAccount -Identity jdoe
Set-ADAccountPassword -Identity jdoe -Reset -NewPassword (Read-Host -AsSecureString "New password")
Set-ADUser -Identity jdoe -ChangePasswordAtLogon $true

# Who is locked out?
Search-ADAccount -LockedOut | Select-Object Name, SamAccountName

# Disable a leaver
Disable-ADAccount -Identity jdoe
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
