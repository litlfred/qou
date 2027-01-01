---
# qou-mfv6
$schema: bean/1.0.0
title: Derive or refute conj:quantum-dilogarithm-binding-energy (E_bind = Phi_q / hbar_q^2)
status: completed
type: task
priority: normal
created_at: 2026-12-07T19:52:05Z
updated_at: 2026-12-27T16:01:22Z
parent: b9cj
---

Split out of prop:quantum-dilogarithm-volume by owner card 2026-12-07 19:18Z (Apply all 18; PR #13096). Phi_q is now def:quantum-dilogarithm-volume; the binding-energy identification rests on conj:topological-mass-formula and conj:quantum-dilogarithm and is not derived. Related: qou-tm3c.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.



## 2026-12-27 07:31Z claimed
Claimed by 'Derive shell closures and magic numbers': derive or refute E_bind = Φ_q/ħ_q², as for qou-asae.



## 2026-12-27 07:34Z refuted
Lean: QOU/MassTheory/DilogVolumeNotBinding.lean, over a commutative ring (ordered where needed), standard axioms only.
1. By its definition Φ_q is the log of the Markov trace of the nuclear word. It is not the dilogarithm of conj:quantum-dilogarithm, which only shares the symbol.
2. At q = 1 the last generator always has one crossing, with factor 1/2. So Φ_1 ≤ −log 2 for every nucleus with A ≥ 2, and Φ_q/ħ_q² has no finite limit. The block expected V̂_i(1) = 1 and Φ_1 = 0; both are false.
3. The mixed crossing is averaged, so its factor is the mean of the nn and pp factors. For q > 1 the deuteron lies strictly between nn and pp under every strictly monotone reading, with either sign, so no such reading binds the deuteron alone. (That only the deuteron is bound is observed, and it stays outside the Lean.)
4. Outside the proofs, ratios to the deuteron: tritium 1.32 (measured 3.81), helium-3 0.91 (3.47), helium-4 2.23 (12.72).
Proposal: retire the conjecture and prf:quantum-dilogarithm-volume to fsh-guts and keep the definition; this goes on the text-fix owner card. Commit 81832c0e79, in the next batch: /mnt/project-files/dilogarithm-volume-2026-12-27/batch2.bundle.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
