---
# qou-jocz
title: Nucleon threshold and two-nucleon window in q (LRD aeon route)
status: in-progress
type: task
priority: normal
created_at: 2026-11-28T21:54:18Z
updated_at: 2026-11-28T22:16:23Z
---

Thread 'Model JWST little red dots as aeon relics', owner chose 'Exclusion then helium ratio' 2026-11-28. Branch claude/lrd-nucleon-threshold-2026-11-28 @48ce3ce91. Proved: borromean_feasible_iff (V^3 confined iff h^2 <= sqrt3-1, q_N=1.51546), vertexPow_feasible_iff_even (q-1/q>=1). Measured: (3,3,m<=40) pairs unconfined above q_D~1.493745. Open: identify V^2,V^5,V^7,V^10 confined in the window; binding energy functional; q direction at bang (owner ruling); A=4 scan off-pin. Audit docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md. No PR yet (ask owner first).

2026-11-28: owner ruling, bang at q→∞ and heat death at q→1⁺ (CCC). Stage-ladder assertions proved in GammaGammaStageLadder.lean (commit 5d07cda76). Blocks redrafted on PR #10182. Still open: pair edge q_D closed form, binding energy, q(t), A=4 scan.
