# 01 · Broken boot & disk recovery

> **TL;DR:** *TODO: e.g. "Partitioned a new disk as GPT with NTFS/exFAT volumes, then recovered a Windows 11 VM from a deliberately corrupted boot configuration using WinRE, bootrec, SFC and DISM."*

**Skills:** diskpart, Disk Management, GPT vs MBR, UEFI, WinRE, bootrec, bcdboot, SFC, DISM · **Time spent:** — · **Date:** —

## Goal / Symptom
**Part A:** a user needs a new data disk set up. **Part B:** "My PC won't start. It says it needs to be repaired."

## Lab tasks
**Part A: storage**
- [ ] Attach a second 10 GB virtual disk to WIN11-CL01
- [ ] `diskpart`: `list disk` → `select disk 1` → `convert gpt` → two partitions (NTFS + exFAT), assign letters
- [ ] Shrink and extend a volume in `diskmgmt.msc`; note what blocks an extend (unallocated space must be adjacent)
- [ ] Compare the file systems: max file size, permissions support, cross-OS use (NTFS / FAT32 / exFAT / ext4)

**Part B: boot failure** (snapshot first: `pre-01-break-boot`)
- [ ] Break the boot config, e.g. `bcdedit /delete {default}` or delete the BCD store on the EFI partition
- [ ] Reboot and record the exact error screen
- [ ] Boot the Windows ISO → Repair → Command Prompt
- [ ] Try `bootrec /fixmbr`, `/fixboot`, `/rebuildbcd`. Note which ones fail on UEFI and **why**
- [ ] Fix with `bcdboot C:\Windows /s S: /f UEFI` after assigning a letter to the EFI partition
- [ ] Once booted: `sfc /scannow` and `DISM /Online /Cleanup-Image /RestoreHealth`

## Environment
WIN11-CL01 (UEFI, GPT), Windows 11 ISO attached as a CD-ROM.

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
