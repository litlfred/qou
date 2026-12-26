---
# qou-rd3i
$schema: bean/1.0.0
title: '#19006 Lean states a CODATA-derived value (132863) in theorem statements'
status: completed
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-26T12:45:00Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

FTableMasterFrontierBridge.lean:510-511 (by decide) and 595 state 11704 < 132863 and 123785 < 132863 < 141324; delta G_MEC = 0.132863 comes from CODATA mu_p/mu_n minus QOU g_cov. Empirical value inside a formal proof (owner rule). Fix: restate as a hypothesis or move to a comparison.

_2026-12-26T10:45Z_ — Claimed by thread "Derive the Dirac operator follow-ups" (https://claude.ai/code/session_01VQDpPfbmCjxD4Y5mVNx9Cm). Plan: drop the CODATA conjuncts (132863) from the two theorem statements (no Lean consumers), keep the model-only parts, and move the CODATA enclosure to a docstring comparison. Branch claude/ftable-f20-no-codata-2026-12-26; PR only on the owner's card. ETA 2026-12-26 13:00Z.

_2026-12-26T11:05Z_ — Owner card 10:51Z "Open PR as done": PR #19746 (conjuncts dropped, comparison as docstring remark). KG PASS, strangler clean. Close when #19746 merges.

## 2026-12-26 completed
PR #19746 merged 12:08Z.
