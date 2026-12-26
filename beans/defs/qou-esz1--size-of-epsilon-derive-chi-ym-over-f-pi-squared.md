---
# qou-esz1
$schema: bean/1.0.0
title: 'Size of epsilon: derive chi_YM / f_pi^2 and the rung step'
status: todo
type: task
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-26T22:20:00Z
updated_at: 2026-12-26T22:20:00Z
parent: qou-0uga
---
Follow-on from qou-4065, which is closed: the sign is on main. On main the size of the GMO deviation is fixed by three numbers:
1. the rung curvature Δ²/δ₁ of the strange-content law (S1: it depends on the step a, which no content block adopts);
2. the singlet ratio u = A/δ₁, which equals 6·(χ_YM/f_π²)/((2+x²)δ) by the named premise WittenVenezianoSingletPremise (#20037);
3. x, which is derived as x² = 2q⁻²/(q²+1) (#19845).
Combined identity (both mechanisms at once): branch claude/gmo-nonet-rung-curvature-2026-12-26 (GmoNonetRungCurvature.lean, from the hub).
**Owner threads:** "Define a lattice topological charge" for χ_YM/f_π² (needs a contact-fixed charge). The step a is open and unowned; fixing it is a convention and needs Carl's tap.
Rules: no empirical values in formal proofs; no fitting; the η and η′ masses are for scoring only (Vol III).
