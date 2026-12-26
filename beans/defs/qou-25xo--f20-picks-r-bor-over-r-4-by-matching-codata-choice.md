---
# qou-25xo
$schema: bean/1.0.0
title: 'F20 picks R_Bor over R_4 by matching CODATA (choice by the miss)'
status: todo
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T16:08:12Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

f20_borromean_pion_cloud_and_recoil_bridge_probe.py lines 566-569 eliminate R_4 when below 92% of CODATA; selection_rationale (703-707) gives only that reason. F28 and F25 inherit the R_Bor choice.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

_2026-12-26_ — Note (thread "Derive the Dirac operator follow-ups"): main 4278583f030 (2026-12-26, f20_microscopic_ga_and_rbor_probe.py + Lean bridge) claims a non-empirical R_Bor-vs-R_4 selection via the N47 FCC touching-bag Kepler ceiling. Whether that closes this bean is the owner's call; not claimed.
