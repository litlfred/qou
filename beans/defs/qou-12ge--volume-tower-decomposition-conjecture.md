---
# qou-12ge
$schema: bean/1.0.0
title: Prove or refute conj:volume-tower-decomposition (Vol(K) = sum_n Phi_n(K), tower-level Chern-Simons integrals, absolutely convergent)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-endomorphism
    - hyperbolic-volume
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-27T15:04:32Z
parent: b9cj
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rule 1). prop:volume-tower-decomposition is now conj:volume-tower-decomposition. No proof existed, and QOU.Archimedean.VolumeTowerDecomposition is a structure whose fields are the summability and HasSum themselves; Phi_n(K) is never defined from the Chern-Simons form. Dependents (conj:cs-evaluation-faithfulness, intro-complex-volume) were relabelled.

## Done when

A definition of Phi_n(K) from the Yekutieli triple data and a proof of the decomposition, absolute convergence and classical-limit collapse (Lean over R, archimedean), or a counterexample.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

## 2026-12-22 — claimed (milestone drain round 4, lane B2; thread "Prove the Wulff stiffness limit", https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Re-measuring on current main.

## 2026-12-22 — re-measured (drain round 4, lane B2, https://claude.ai/code/session_01Qmmkt8B5tfg6onU4LmB8aA)
Main 8149dbf: volumeTowerDecomp_4_1/5_2/B3 are now `geometricDecomposition` (Φ_n = (vol/2)(1/2)^n, HyperbolicVolumeTranscendence.lean:336), and `csFaithfulOfGeometric` fills CSEvaluationFaithful for any positive volume. That split is not built from Chern–Simons integrals, so it inhabits conj:cs-evaluation-faithfulness with no content (the qou-ffwk defect shape). VolumeTowerDecomposition itself still assumes the sum (block note 2026-12-11) and no Φ_n is defined from the CS form (qou-s4xp). Owner card posted: move the made-up split and its instances to fsh-guts. TowerHeightAttack.lean:57 still describes the old baseline split.


## 2026-12-22 — claim released (lane B2)
PR #17196 removes the made-up split; the conjecture itself needs Phi_n(K) defined from the Chern-Simons form (qou-s4xp). Research, not drained here.

## 2026-12-27 — see qou-s4xp: both natural definitions of Phi_n are settled in Lean drafts (collapse at n >= 1; failure at n = 9 for the winding split). Owner card pending. https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD



## 2026-12-27 12:19Z
Two natural definitions of Φ_n were tested in Lean. (a) Over the brane tower, evaluating the lift by zero sections gives Φ_n = 0 for n ≥ 1, and that tower has no obstruction classes. (b) Splitting Vol(4₁) by powers of its shape parameter gives zero at every multiple of 3, where Bring's Kummer class is nonzero from n = 9 on. litlfred chose 'Replace with the theorem' for both conjectures, so qou-s4xp, qou-w23g and qou-12ge close together once that change merges; an owner card for the PR is pending.

## 2026-12-27T15:04Z closed
Merged in litlfred/qou#20716 (9b56265c17): both conjectures are replaced by prop:tangent-tower-evaluation and rem:tangent-tower-evaluation and retired to fsh-guts. Neither was proved as stated, because the level terms were never defined.
