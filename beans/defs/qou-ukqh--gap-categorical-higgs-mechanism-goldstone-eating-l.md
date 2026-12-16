---
# qou-ukqh
$schema: bean/1.0.0
title: 'GAP: categorical Higgs mechanism — Goldstone-eating linking, post-breaking Markov traces and the E_x·mu_0 scale are not derived (CategoricalHiggsMechanism has no instance)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - lean
    - gap
    - 8f-ew
created_at: 2026-09-03T09:08:31Z
updated_at: 2026-12-16T14:51:53Z
parent: qou-20sx
---

Class B gap (SM-surface Lean sweep, bean qou-08zf, 2026-09-03). mass-theory/categorical-higgs-mechanism.lean now carries a content-bearing DEPENDENT conjecture class (instance binder [WeinbergAngleCategorical …] is the §3b-tax dependency edge): q_generic, MassEigenstateCountThree lk (exactly three bosons with lk = 1, photon lk = 0, over an explicit EWBoson type), CategoricalMassFormula trM e β scale m (m_X = scale · tr_M(e_X β_X e_X)), photon_massless. The consequences linked_iff_ne_photon_of_higgs and photon_projected_trace_eq_zero are derived. The old mkSkeleton (an inhabitant built from trivial and global instances) is removed.

OPEN (Steps A–D of the .md): construct the post-breaking 2-component links from the pre-breaking 1-component knots plus the Higgs doublet, compute their linking numbers and Hoefsmit-projected Markov traces, and derive the scale E_× · μ₀. Tower status ORDER-ZERO-ONLY (one Hoefsmit projection per boson at fixed n).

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

## 2026-12-04 — inconsistency noted (S4 electroweak sibling)
`CategoricalHiggsMechanism` asks for three massive bosons with lk = 1, but `conj:electroweak-higgs-torus-link-triplet` gives W, Z, H = T(2,4), T(2,6), T(2,8) with lk = 2, 3, 4. Resolve before either is instanced. Higgs knot: 4₁ and T(2,8) both kept open (Carl's tap, 2026-12-04). Gap map: `docs/audits/2026-12-04-electroweak-gap-map.md`.

## 2026-12-04 — self-conjugacy test (S4)
`HiggsSelfConjugacyTest.lean` (PR #11308): a self-conjugate word has lk = 0, so T(2,8) (lk 4) and Z = T(2,6) (lk 3) are not their own antiparticles under def:antiparticle; 4₁ passes. By component count 4₁ reads as a fermion and T(2,8) as a boson. No candidate passes both; a boson passing both needs 2 components and lk = 0. Gap map §7.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).

## 2026-12-15 — re-measured for the Lean gap tranche (owner "fix all gap")
Still blocked on the lk inconsistency (CategoricalHiggsMechanism lk = 1 vs triplet T(2,4),T(2,6),T(2,8) lk 2,3,4) and the open Higgs-knot choice (4₁ vs T(2,8)). Needs a ruling before any instance.
- **Closed 2026-12-16T14:51:53Z:** Rebase-merged on `main` via PR `#15176` (`d6dcb984091`).
