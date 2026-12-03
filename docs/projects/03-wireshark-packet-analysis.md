# 03 · Packet analysis with Wireshark

> **TL;DR:** *TODO: e.g. "Captured and annotated DHCP, ARP, DNS and TCP traffic in my lab to see at the packet level what `ipconfig /renew`, `ping` and a blocked port actually do."*

**Skills:** Wireshark, tcpdump, display filters, DHCP DORA, ARP, DNS, TCP 3-way handshake, RST vs timeout · **Time spent:** — · **Date:** —

## Goal
Go one level deeper than the commands from Project 02 and see the packets behind each symptom.

## Lab tasks
- [ ] Capture on the `lab-net` bridge from the Linux host, or install Wireshark on WIN11-CL01
- [ ] **DHCP DORA:** `ipconfig /release && ipconfig /renew`, filter `dhcp`, label Discover / Offer / Request / ACK
- [ ] **ARP:** `arp -d *`, then ping the gateway, filter `arp`, show who-has / is-at
- [ ] **DNS:** `nslookup example.com`, filter `dns`, show the query, the response and the TTL
- [ ] **TCP handshake:** SSH or HTTP to UBU-SRV01, filter `tcp.flags.syn==1`, show SYN / SYN-ACK / ACK
- [ ] **Blocked port:** compare `ufw deny` (silent drop → retransmissions) with `ufw reject` (RST / ICMP unreachable). Explain how each looks to the user
- [ ] Annotate 4–5 screenshots; export small `.pcapng` files containing lab traffic only

## Environment
Capture point: *TODO*. Wireshark version: *TODO*.

## Filters I used
| Purpose | Display filter |
|---|---|
| DHCP | `dhcp` |
| ARP | `arp` |
| DNS | `dns` |
| TCP handshakes | `tcp.flags.syn == 1` |
| Resets | `tcp.flags.reset == 1` |
| Retransmissions | `tcp.analysis.retransmission` |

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
