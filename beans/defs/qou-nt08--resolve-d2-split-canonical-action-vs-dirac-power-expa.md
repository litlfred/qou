---
# qou-nt08
$schema: bean/1.0.0
title: 'Resolve: prop:qou-canonical-action D² = q·R_∫ + … vs dirac-power-expansion (R_∫ cannot arise from D^k)'
status: completed
type: task
priority: high
tags:
    - named-choices
    - strangler
created_at: 2026-12-04T16:00:00Z
updated_at: 2026-12-14T23:46:29Z
parent: qou-nt07
---

prop:qou-canonical-action displays D_∇² = q·R_∫ + tr_A(F∧_q⋆_qF); its own 2026-12-03 caveat says this is stated, not proved, and ill-typed. rem dirac-power-expansion-action-terms item 3 proves R_∫ cannot arise from any power of D_∇ (D is built from ∇, ξ, q; tr(D^k) is independent of ∫_A), and item 1 that tr(D²) is linear in curvature. Owner ruling 2026-12-03: 'B now, C as a derivation track; Work the derivation'. Resolution needs the owner's card (core definition).

## 2026-12-14 — reconciled (milestone drain batch E, thread "Work the strangler and mass-formula beans", session https://claude.ai/code/session_01Qmmkt5DCoqzswwWafzPcYV)
Resolved by the owner card of 2026-12-04 ("Both: restate now, research"; see qou-nt09). On main bef0c2941, prop:qou-canonical-action (qou-canonical-action.md) no longer displays D² = q·R_∫ + …: it states S_q = tr(L_q) + tr(q·R_∫), says the gravity summand is added, not produced, and cites dirac-power-expansion for why no power of D_∇ yields R_∫. The research half (a Clifford-type datum) is qou-nt09.
