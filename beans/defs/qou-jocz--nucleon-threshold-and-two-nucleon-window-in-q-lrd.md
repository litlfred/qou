---
# qou-jocz
$schema: bean/1.0.0
title: Nucleon threshold and two-nucleon window in q (LRD aeon route)
status: todo
type: task
priority: normal
created_at: 2026-11-28T21:54:18Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-v2om
---

Thread 'Model JWST little red dots as aeon relics', owner chose 'Exclusion then helium ratio' 2026-11-28. Branch claude/lrd-nucleon-threshold-2026-11-28 @48ce3ce91. Proved: borromean_feasible_iff (V^3 confined iff h^2 <= sqrt3-1, q_N=1.51546), vertexPow_feasible_iff_even (q-1/q>=1). Measured: (3,3,m<=40) pairs unconfined above q_D~1.493745. Open: identify V^2,V^5,V^7,V^10 confined in the window; binding energy functional; q direction at bang (owner ruling); A=4 scan off-pin. Audit docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md. No PR yet (ask owner first).

2026-11-28: owner ruling, bang at q→∞ and heat death at q→1⁺ (CCC). Stage-ladder assertions proved in GammaGammaStageLadder.lean (commit 5d07cda76). Blocks redrafted on PR #10182. Still open: pair edge q_D closed form, binding energy, q(t), A=4 scan.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-20 — progress (thread "Explore q phase transitions for BAO and little red dots")

Status todo → in-progress. PR #15012 (issue #15009), audit `docs/audits/2026-12-15-baryon-pressure-ladder.md`:
- Proved in Lean (`QOU/MassTheory/BaryonPressureLadder.lean`): the edges in the quantum pressure P = q + q⁻¹ − 2 via (q − q⁻¹)² = P(P+4); the nucleon word's own recurrence (M³)² = (t³−3t)M³ − 1; elliptic iff x < 1 (q < φ); V^{3m} feasible iff C_m(2 − 3x² − x³) ≥ 0.
- q(t): searched; corpus has a clock (t = ħ_q·𝒯) but no law; T_q-as-radiation-temperature refuted. Item "q(t)" stays open; it needs a kinetic term for the aether field.
- η: word-count and equilibrium ideal-gas routes both negative (rounds 3–4); η is a frozen asymmetry needing q(t).
- Mirror test: nucleon/antinucleon, e±, 4₁ symmetric under the q-ILP; only the single crossing is asymmetric (= δ_CP).
Still open from this bean: binding energy functional; A = 4 scan off the pin.

## ⁴He q-scan, first point (2026-12-20)
- Preregistered reading-3 test (every two-row χ_λ ≥ 0) FAILS at the pin q₀: χ_(11,1) = −1.482, χ_(8,4) = −2.979. Prediction refuted. Post hoc (not preregistered): Σ y_λ χ_λ = +0.01124 > 0 at q₀, the corpus's ⁴He mass form. Reading 3 is stricter than the corpus ⁴He formula. Details: /mnt/project-files/bao-lrd-2026-12-15/he4-scan/findings-he4-partial.md. Other q points still running.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** the binding-energy functional, the law q(t), a closed form for the pair edge q_D, and the rest of the helium-4 scan.
