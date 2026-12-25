---
# qou-vcai
$schema: bean/1.0.0
title: 'N43 retirement imports the declined QHD-I vector field and picks the scalar law by its miss'
status: todo
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T16:08:12Z
parent: qou-nt00
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

N43 (retired in #18952 via #18928/#18925, extended #19188/#19189) uses the Walecka QHD-I omega-type vector self-energy (U_V = +359 MeV) that the 2026-12-13 owner ruling 'Leave N43 counted' declined, and picks the linear scalar law over ZM1/Exp/QMC because only it fits the seven magic numbers (choice by the miss). #19188 adds f_pi and a chiral f0(500). Only authority cited after Dec 13 is the general 'Close what you can.' Owner card pending in the N43/N63 thread.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).
