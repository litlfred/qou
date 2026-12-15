---
# qou-nk53
$schema: bean/1.0.0
title: 'Derive or drop the 23/20 cap on the Lipkin–Nogami gap ratio (named choice N53)'
status: completed
type: task
priority: normal
tags:
    - n-table
    - nuclear
    - named-choice
    - unstaffed
parent: qou-nt00
related: [qou-dn2m]
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-15T02:03:59Z
---

Opened 2026-12-11 on the owner card (verbatim) *"Named choices, no number change"* and the owner's words in thread "Audit the production nuclear constants": *"try derive fitted"*, *"make sure tracked"*. Audit: docs/audits/2026-12-11-production-nuclear-constants.md (PR #13437). Producer: computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py (#13354 arm_4).

q_ln = min(23/20, Δ_eff^LN / Δ_eff^unif). The cap binds at 54 of 94 fillings, but removing it leaves every compared median unchanged (β⁻ mean −0.27 keV). Lipkin 1960 and Nogami 1964 have no such cap.

**Task.** Either show a bound on the ratio from the LN equations (then the cap is a theorem) or drop the cap (owner card, a production change of 0.27 keV mean).

**Rules.** No fitting; owner card before any production change.

2026-12-15: owner card tap 01:23:19Z "Drop the cap". PR #14521 merged; issue #14519. Production arm unchanged; arm-1 LN-only ablation mean −0.14 keV, medians −0.70/−3.05 keV; mid-shell Δ_LN now 38–57 % above Δ̄ (the cap had hidden this). Session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV
