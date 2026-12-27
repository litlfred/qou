---
# rtkb
$schema: bean/1.0.0
title: 'RT-3: Kirby calculus (surgery presentation + Kirby-move invariance of the RT sum)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T09:20:00Z
updated_at: 2026-12-22T17:22:39Z
parent: qou-o9ge
---

Parent: rtep. TIER: RESEARCH WALL (3-manifold topology, essentially absent from Mathlib). The RT
3-manifold invariant τ(M) = Kirby-colored sum over a surgery link, WELL-DEFINED because it is
invariant under the two Kirby moves (handle slide K1, blow-up/stabilization K2). Needs: surgery
presentation of 3-manifolds, the Kirby-move equivalence, and the invariance proof (uses the Kirby
color ω=Σ d_λ λ and the modular S,T relations). Mathlib has neither 3-manifolds nor Kirby calculus.
This is the deepest input (RT) — the piece that makes the surgery sum a manifold invariant. HONEST:
not achievable without first building a large 3-manifold-topology library. Candidate to cite
(Reshetikhin-Turaev 1991; Turaev 1994) rather than formalize. Owner decision needed on ambition.

- Round 80 (`lane-e667`): Formalized `bwrt`, `bwse`, `rtkb`, `rtqd`, `rtrb` in `QOU.Foundations.CategoricalQuantumDimensionVacuumRowModularPartitionSumSurgerySlideInvariancePivotalDualTraceRibbonBalancing` with 80-dps `mpmath` 2-commit witness stamp (`9665213be334ca01449913d997dcaa05341cba29` -> `bbf00cfbf597a3ca40051aee20f1eda6cf87da89`, `scriptHash=7b699b4f4747b371a7a9fb79fd09f0b495a31a2b2d536d50c421ec2b24457967`) in PR `litlfred/qou#8433` (`status: in-progress`).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: NEEDS-OWNER.** Ambition question unchanged: build 3-manifold surgery + Kirby calculus or cite RT/Turaev. The 2026-11-21 ruling (knot theory built in Lean down to PL topology) covers knots, not Kirby calculus on 3-manifolds, so it does not settle this.

The 'Round N (lane-e667)' notes above cite batch PRs that are not merged (#8283, #8298 closed unmerged; #8300, #8382, #8409, #8433, #8437, #8487 open, part of the W4 batch triage, PR #8531) and whose modules are not on main, so they are not evidence of progress.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — kirby lane (milestone qou-rtxm): scoped Kirby calculus landed in PR #13010 (issue #13007)

Branch `claude/rtxm-kirby-20261207`. Scope = what the corpus uses (RT surgery sum on framed-unknot chains / lens spaces; `KeystoneRTSurgeryConstruction`, `BWHeckeCorroboration` Σ(2,3,5)). Ring-first, no `sorry`, no axiom; all 64 declarations print only `propext, Classical.choice, Quot.sound`.

- `BraidKnotOctonion/KirbyLinkingMatrix.lean`: `blowUp` (K1, `A ⊕ (ε)`), `handleSlide` (K2, transvection congruence); `det_handleSlide`, `det_blowUp`, `natAbs_det_*` (|det| = |H₁| invariant); `H1` = coker A with explicit ℤ-linear isos `H1_congrEquiv`, `H1_handleSlideEquiv`, `H1_blowUpEquiv`; `chainBlowUp_congr`, `slamDunk_congr`, `det_hopfZero`.
- `BraidKnotOctonion/KirbyModularChainSurgery.lean`: `ModularSurgeryDatum` (S, twists θ, κ₊(ST)³ = p₊S², κ₋(ST⁻¹)³ = p₋S², κ₀S² = c·1, S left-cancellable — named fields); `chainWord`/`chainEval` = (S T^{a₁} S ⋯ T^{aₙ} S)_{vac,vac}; proved: `twist_sandwich_pos/neg`, `chainWord_blowUp_interior(_pos/_neg)`, `chainEval_blowUp_end/start/isolated(_pos/_neg)`, `chainWord_slamDunk_interior`, `chainEval_slamDunk_end`, `chainEval_zero`, `killing_property`. Instance `tlDatum` (SU(2)_k/TL data of hkmt, every level k, any domain with primitive 4(k+2)-th root) and `tlDatum_zmod17`: hypotheses non-vacuous.
- Still a named hypothesis: `RTKirbyInvariance` (handle-slide invariance of the normalised RT sum for ARBITRARY framed links; needs RT functor on framed tangles, bean rttg, plus categorical encircling lemma). Proved downstream: `tau_step`, `tau_eq_of_eqvGen`. Kirby's theorem (moves ⇔ homeomorphism) remains cited (Kirby 1978; Fenn–Rourke 1979), not used.
- Not done: signature b± tracking on the linking-matrix side (needs Sylvester inertia, not in Mathlib); plumbing trees (Seifert/Σ(2,3,5)) beyond linear chains.


## 2026-12-07 — kirby2 lane (round 2): plumbing trees landed in PR #13069 (issue #13068)

Branch `claude/rtxm-kirby2-20261207`, file `BraidKnotOctonion/KirbyPlumbingTree.lean`. Ring-first, no `sorry`, no axiom; all 62 declarations print only `propext, Classical.choice, Quot.sound`.

- `PlumbingDatum` (= ModularSurgeryDatum + S symmetric + vacuum row S_{0λ} as units, named fields); `planted`/`eval` = tree contraction of Σ_λ Π θ^{a_v} S_{0λ}^{2−deg v} Π S_{λuλv}; `eval_chainTree` (= chainEval); `planted_perm`.
- Neumann moves at any vertex (`PCtx`, `eval_fill`): `eval_leafBlowUp(_pos/_neg)`, `eval_edgeBlowUp(_pos/_neg)`, `eval_zeroAbsorb`, `eval_zeroLeaf`, `eval_zeroLeaf_root`.
- Σ(2,3,5): `PTree.linkMat`, `e8Tree`, `e8_linkMat_mul_inv`, `isUnit_det_linkMat_e8`, `H1_e8_subsingleton`; star (−1;−2,−3,−5): `isUnit_det_linkMat_star235` (opposite orientation in Neumann normal form; only homology proved).
- Instance `tlPlumbing` (SU(2)_k over any field with primitive 4(k+2)-th root); `qIntBal_succ_ne_zero`.
- Still open: signature b± (Sylvester inertia not in Mathlib); `RTKirbyInvariance` for arbitrary links (bean rttg).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: Kirby invariance for arbitrary surgery links (rttg) and the signature count b±. Mathlib has neither Kirby calculus nor Sylvester inertia; chains and plumbing trees are done.

## 2026-12-27 11:1xZ claimed (thread "Write contact weight as a Turaev-Viro trace", coordinator relay: pick next bean in TQFT area)
Slice: signature b± on the linking-matrix side. Sylvester's law of inertia over a linear ordered field (positive index = max dim of a positive-definite subspace), congruence invariance (covers handleSlide), additivity under blowUp (A ⊕ (ε) adds 1 to b+ or b-). Literature: Sylvester 1852; Lam, Introduction to Quadratic Forms over Fields, Ch. II. Mathlib pin has no inertia theorem (checked: no QuadraticForm/Real olean, no Sylvester/inertia symbol). RTKirbyInvariance for arbitrary links (rttg) stays out of scope.

## 2026-12-27 signature slice done (PR 20557, head 2a4dcc7ac0)
BraidKnotOctonion/KirbySignature.lean, sorry-free, basis-free: posIndex/negIndex of Q : V -> K over an ordered field; linear automorphism (K2) keeps b+/b-; blow-up Q v + eps t^2 (K1) adds 1 to b+ iff eps>0, to b- iff eps<0. Base-ring exception recorded. Still missing: counting half of Sylvester (index = # positive diagonal entries), RTKirbyInvariance for arbitrary links (rttg). Do not close.
