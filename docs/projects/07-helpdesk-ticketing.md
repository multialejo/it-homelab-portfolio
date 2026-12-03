# 07 · Help-desk ticketing system & knowledge base

> **TL;DR:** *TODO: e.g. "Deployed osTicket with Docker on Ubuntu Server, set up categories, priorities and SLAs, logged and resolved N tickets from my lab incidents, and wrote 5 end-user KB articles."*

**Skills:** Docker / Docker Compose, osTicket or GLPI, SLAs, ticket triage, customer communication, technical writing · **Time spent:** — · **Date:** —

## Goal
Bring my lab work into a real support process: every incident becomes a ticket, and
every fix that will come up again becomes a knowledge base article.

## Lab tasks
- [ ] Install Docker Engine + Compose plugin on UBU-SRV01
- [ ] Deploy osTicket (or GLPI) + MariaDB with `docker compose`. Store passwords in a `.env` file that is **not committed**
- [ ] Configure departments (IT Support), help topics (Network, Account/Access, Software, Security), priorities, and SLA plans (P1 = 4 h, P3 = 2 business days)
- [ ] Create fictional users and agents
- [ ] Log one ticket for each incident from projects 01–06 (user's words → triage → work notes → resolution), using `templates/ticket.md` as a guide
- [ ] Write 5 end-user KB articles in [Knowledge Base](../kb/index.md) (plain language, screenshots, ≤ 1 page)
- [ ] Optional: send email notifications through a test SMTP catcher (MailHog / Mailpit container)

## Environment
UBU-SRV01, osTicket/GLPI at `http://10.10.10.20:8080` (lab-net only).

## Ticket metrics (from my lab)
| Category | Tickets | Avg. time to resolve | SLA met |
|---|---|---|---|
| | | | |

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
