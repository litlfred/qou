---
# qou-sdx12
$schema: bean/1.0.0
title: 'Typed measured values that disagree with AME2020 (flagged, not corrected)'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - owner-decision
created_at: 2026-12-04T19:55:00Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-sdx0
---

From the sdx7 drain (PR 11476): 199 named inputs in computations/named_inputs.json carry typed digits that are not a correct rounding or truncation of the AME2020 value they name (older AME edition, another u, or a typo). They were moved with their values unchanged. Table: docs/audits/2026-12-04-named-inputs-flagged-values.md (largest: Ge-74 B/A 8.7264 vs 8.7252, Be-9 B 58.17 vs 58.164, Li-5 B 26.328 vs 26.331, He-6 B 29.26836 vs 29.27112).

Upgrading any of them to the AME2020 value changes compute output, so it needs the owner's call: upgrade all to AME2020, keep as typed, or per row.

## 2026-12-07 — completed

Resolved by the owner's card 2026-12-04 19:41Z "Upgrade all to AME2020" and the follow-up "use on ame2020 soruce for all infra" (owner-rulings row 2026-12-04). The gate `scripts/ame2020-single-source.py --check` is green on main (2026-12-07 13:45Z): 218 AME2020 names computed from the AME2020 file, 0 typed AME values left. Thread "Make all compute exact".
