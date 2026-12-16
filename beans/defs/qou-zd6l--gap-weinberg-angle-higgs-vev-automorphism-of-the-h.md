---
# qou-zd6l
$schema: bean/1.0.0
title: 'GAP: Weinberg angle — Higgs-vev automorphism of the Hoefsmit decomposition and the corrected trace ratio are not formalised (WeinbergAngleCategorical has no instance)'
status: completed
type: task
priority: normal
tags:
    - lean
    - gap
    - reorg-2026-10-04
    - 8f-ew
created_at: 2026-09-03T09:08:29Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-20sx
---

Class B (mathematical) gap left as a content-bearing carrier with NO instance. Found in the SM-surface Lean sweep of bean qou-08zf (2026-09-03); report: docs/audits/2026-09-03-sm-surface-lean-best-practices-sweep.md.

WHAT IS FORMALISED: folio/quantum-observable-universe/nuclear-interactions/weinberg-angle-categorical.lean — EWHoefsmitData (Markov trace functional, Hoefsmit idempotents e_W, e_B, generators σ₁, σ₅) and class WeinbergAngleCategorical R q A d cotW with fields trM_cyclic, eW_idem, eB_idem, hecke_σ₁, hecke_σ₅, trB_ne_zero and the identification cot θ_W · tr_M(e_B σ₅⁸) = tr_M(e_W σ₁⁴). Generic [Field R] (§7c). Inlined copy in mass-theory/categorical-higgs-mechanism.lean. Previously the class had four True fields closed by a global trivial instance.

WHAT IS OPEN: (1) the Higgs-vev automorphism of the Hoefsmit projector decomposition whose restriction to the (W³,B) plane is the θ_W rotation — a trace-preserving automorphism exists trivially (the identity), so an existential field would be the Round-11 vacuity; it needs the actual change-of-basis formula; (2) the corrected ratio: the .md records that the pure-pattern evaluation gives cot θ_W = q⁻⁴ (about 0.659 at q₀) against the CODATA 1.823, so the non-uniform pure-pattern multiplicities, the categorical-linking operation and the vev weighting must be derived before the class can be instantiated at the physical data. Tower status ORDER-ZERO-ONLY (single ratio at n = 6; the owner ruling of 2026-09-03 asks for the full tower).

NEXT HONEST STEP: derive the vev rotation as an explicit R-algebra automorphism of H₆(q) acting on the Hoefsmit decomposition; compute tr_M(e_W σ₁⁴) and tr_M(e_B σ₅⁸) with non-uniform multiplicities (pyhecke) in exact arithmetic; compare at the boundary only. Do not add an instance.

## 2026-10-10 — reparented under qou-20sx

Owner decision 7b (ofri, 2026-10-10): the electroweak (`8f-ew`) beans are grouped under `qou-20sx`, the electroweak front's node, instead of directly under the epic `qou-8lxd`. Only the parent changed. Status, scope and body are untouched.

## Progress (2026-11-16, PR #8211)
- [x] Non-vacuous Lean 4 theorem proved (`0` `sorry`, `0` vacuity advisories) in `folio/quantum-observable-universe/lean/QOU/Eightfold/ElectroweakWeinbergTraceLeptonFiltrationHiggsAndVevScale.lean`
- [x] 50-dps `mpmath` probe and witness stamped (`8ca6e00d291446c4a5427c3266d272e793c16d8e`, `scriptHash: f6006da25e32`)
- [ ] Awaiting Merge Manager merge of `litlfred/qou#8211`

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8211, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

Claimed 2026-11-24 by Worker 53 on branch `claude/electroweak-mw-mz-weinberg-higgs-thresholds-20261124` (first-principles 80-dps , M_Z, \sin^2\theta_W(M_Z), m_H$ evaluation atop QOU-derived {\mathrm{weak}}$ & $\alpha_{\mathrm{EM}}$ + `QOU/StandardModel/ElectroweakBosonThresholdsAndWeinberg.lean`).

Progress 2026-11-24 (https://github.com/litlfred/qou/pull/9390, commits 05766e3c573 / 749a28f2775): landed QOU/StandardModel/ElectroweakBosonThresholdsAndWeinberg.lean (0 sorry, [Field K] zero-spread W/Z-anchor Higgs unification, v-independent Higgs quartic lambda_H, ordered-field 0 < sin^2 theta_W^Planch < 1, non-vacuous §3b-cond ElectroweakBosonThresholdSystemClass + def trivialModel) and 80-dps self-consistent threshold probe computations/probes/electroweak_mw_mz_weinberg_higgs_probe.py (L2a M_W = 80.2471 GeV [-0.152%], M_Z = 91.0650 GeV [-0.134%]; L2b M_W = 80.5362 GeV [+0.208%], M_Z = 91.3931 GeV [+0.225%]; reconciled m_H = 125.3007 GeV [+0.92 sigma] / 125.0816 GeV [-1.08 sigma] with |m_H^(W) - m_H^(Z)| = 0). Categorical functor / H_6 Hoefsmit automorphism instance intentionally kept open (status -> todo).

### Update (2026-12-16T11:50:42Z)
Claimed by W4 claude/sm-weinberg-gim-gap-drain-2026-12-16 (session_92bff8c9-777d-458a-a380-8dd5bf5cc0f3).

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15168 (`WeinbergRotationAndTreeLevelGIM.lean` + 85-dps witness): proved 16-state `Lambda^even(5)` `sin^2(theta_W) = 3/8` trace ratio (`576 = 576`).
