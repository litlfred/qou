---
# qou-s4xp
$schema: bean/1.0.0
title: Construct the Chern–Simons level decomposition Phi_n(K) of hyperbolic volume so conj:cs-evaluation-faithfulness can be stated
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-27T15:04:32Z
parent: b9cj
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the toy inhabitants `csFaithfulOfGeometric`, `csFaithful_4_1`, `csFaithful_5_2`, `csFaithful_B3` (a hand-chosen geometric series (vol/2)(1/2)^n) made the conjecture look settled; they are in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/partial-sources/`. The structure `CSEvaluationFaithful` stays (TowerHeightAttack uses it) but its decomposition is arbitrary data. Open-work work item: qou-w23g; related defect: qou-1vu3.

Missing object: the level-n Chern–Simons period contribution Phi_n(K) attached to the Yekutieli obstruction tower, as a definition.

Done when: faithfulness (kappa_n nonzero implies Phi_n(K) nonzero) is a named Prop on that decomposition.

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



## 2026-12-27 11:40Z claimed
Claimed by 'Prove Bloch group and Borel regulator results'.

## 2026-12-27 — claimed, two definitions of Phi_n tested in Lean (thread "Prove Bloch group and Borel regulator results", https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD)
1. Brane tower. A point of T^nG over S is a point of G over S[e1..en], ei^2 = 0. Phi_n := coefficient at e1...en of an evaluation natural in the coefficients. On the lift that all cofaces preserve (unique: TangentAlgebra.existsUnique_const) Phi_0 = the value and Phi_n = 0 for n >= 1 (`TangentTower.contribution_const`, compiled, not on main). By prop:tangent-torsor-lifting item 2 this tower has no obstruction classes, so faithfulness holds with nothing to detect.
2. Winding of the dilogarithm. Vol(4_1) = sum 2 sin(n pi/3)/n^2, and the terms at 3 | n vanish; with the Kummer classes of Bring's surface (chi = -6, non-zero for n not dividing 6) faithfulness is false, first at n = 9 (`figureEight_windingSectors`, compiled, not on main).
Neither classes are functions of K, so the conjecture links two unrelated sequences. Drafts: /mnt/project-files/bloch-group-drafts/s4xp/. Owner card on what to do with the two conjectures follows.



## 2026-12-27 12:19Z
Two natural definitions of Φ_n were tested in Lean. (a) Over the brane tower, evaluating the lift by zero sections gives Φ_n = 0 for n ≥ 1, and that tower has no obstruction classes. (b) Splitting Vol(4₁) by powers of its shape parameter gives zero at every multiple of 3, where Bring's Kummer class is nonzero from n = 9 on. litlfred chose 'Replace with the theorem' for both conjectures, so qou-s4xp, qou-w23g and qou-12ge close together once that change merges; an owner card for the PR is pending.

## 2026-12-27T15:04Z closed
Merged in litlfred/qou#20716 (9b56265c17): both conjectures are replaced by prop:tangent-tower-evaluation and rem:tangent-tower-evaluation and retired to fsh-guts. Neither was proved as stated, because the level terms were never defined.
