---
# qou-jsjv
$schema: bean/1.0.0
title: 'Settle conj:jsj-decomposition-linearity: volume claim needs the atom knot to be a braid'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - knots-particles-confinement
created_at: 2026-12-15T19:37:55Z
updated_at: 2026-12-22T11:20:23Z
parent: b9cj
---

Tracking bean for `conj:jsj-decomposition-linearity` (result-completeness case b). Owner card tap 19:34:37Z 2026-12-15, "Add trace part, keep volume open". The trace side is proved (tr_atomWord, AtomTracePoleOrder). The volume claim is open because each production nucleon block contains two averaged letters (σ+σ⁻¹)/2, so the atom word is not a braid and has no single closure.

## Done when
def:atom-knot names a braid (then Birman's connected-sum splitting and cited volume additivity apply), or the owner rules the volume claim retired or kept open with this bean.


## 2026-12-19 — a reading that settles the volume half without making the atom a braid (CKM CP sign thread; owner card raised)

Literature first: the 2026-11-28 P0 audit (docs/audits/2026-11-28-conjecture-audit-P0.md) already shows the pp/nn case. With blocks joined by single crossings σ_{3k}^{±1}, the closure is an iterated connected sum, closure(β₁·σ·β₂) = β̂₁ # β̂₂. Simplicial volume is additive under connected sum of links and over incompressible tori: Gromov 1982 (held, `gromov1982`) and Soma 1981, *The Gromov invariant of links*, Invent. Math. 64 (not held; it would need ingest and a bib entry). The pieces of the decomposition are the summand complements plus Seifert composing spaces, which have volume 0.

What the branch-link wording adds (def:atom-word already defines branch links):

1. **Every branch is a braid** on n = 3(Z+N) strands: Z+N disjoint 3-strand blocks plus one crossing per adjacent pair. Its closure is the connected sum of the Z+N block closures. A connector's sign, including the averaged pn connector, does not change the summands, so it does not change the volume.
2. **For each branch b:** v₃‖S³∖K_b‖ = Σ_i v₃‖S³∖β̂_{i,b_i}‖. This is linear in (Z, N) only when every proton block takes the same branch, and likewise every neutron block.
3. **For the branch mean** (the averaged letters are ½(σ+σ⁻¹), so the measure is uniform and independent across letters and blocks): by linearity of expectation, **mean_b Vol(K_b) = Z·V̄_p + N·V̄_n exactly**. Here V̄_p and V̄_n are the means over a single block's branches (four, for two averaged letters per block). Both are isotope-independent, because def:atom-word uses the same proton and neutron normal form in every atom.

So the headline equation holds for the uniform mean over branches (in simplicial volume, which equals hyperbolic volume when the summands are hyperbolic). It holds for a single branch only when branch choices are uniform per species. The wording "decomposes into exactly Z proton and N neutron hyperbolic pieces" is not literally right: there are also Z+N−1 composing spaces of volume 0, and a block closure need not be hyperbolic.

Owner card (CKM thread): restate the volume claim as a proposition about the branch mean (cited Gromov/Soma, with a short Lean lemma for the mean), or keep it open. No content changed yet.


## 2026-12-23 — thread "Close derivation gaps in mass and atomic work"
The Lean lemma for the branch mean is written (`BranchMeanAdditive.branch_mean_two_species`). Additivity of the volume over blocks is its hypothesis (Gromov, Soma, cited). The restatement of the claim is still the owner's decision.
Branch claude/project-thread-g6o3hm, commit 28da9cc4f6 (PR #18304, issue #18302). Note: docs/audits/hydrogen-spectral-algebra/2026-12-23-coulomb-derivation-gaps.md.
## 2026-12-27 — additivity is now proved in the paper

PR 20155 (thm:closed-braid-simplicial-volume part 3, Lean `MathlibExt.LinkVolume.linkVol_join`) proves simplicial volume additive under joining by one crossing σ_n, which is how branch links are built. The branch-mean restatement no longer needs Gromov/Soma citations or a Soma ingest; it is provable in Lean from linkVol_join plus linearity. New owner card posted in the CKM CP sign thread (replacing the 2026-12-19 card).
## 2026-12-27 — restated and proved (owner card "Restate and prove it", 02:35:01Z)

The block is now `prop:branch-mean-volume-linearity`: the uniform mean simplicial volume over the branch links is `Z·v̄_p + N·v̄_n`, proved by `QOU.MassTheory.BranchMeanVolume.branch_mean_linkVol` (lean-direct exit 0, standard axioms). Commit eaf3c128e2 on PR 19805. Still open, not part of this bean's claim: identification with hyperbolic volume (cited, unused) and whether a single branch (rather than the mean) carries the linear law.
