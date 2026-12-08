---
# rtrb
$schema: bean/1.0.0
title: 'RT-1: RibbonCategory layer (twist θ) on Mathlib BraidedCategory+RightRigidCategory'
status: completed
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T09:20:00Z
updated_at: 2026-11-22T22:05:00Z
parent: qou-o9ge
---

Parent: rtep. TIER: ACHIEVABLE (~1-2 sessions). Mathlib has BraidedCategory + Right/LeftRigidCategory
but NOT ribbon (no twist/balancing θ_X : X ≅ X with the ribbon axioms θ_{X⊗Y}=(θ_X⊗θ_Y)∘β²,
θ_{Xᘁ}=(θ_X)ᘁ). Define a RibbonCategory class extending Mathlib's, prove the categorical dimension
qDimObj (already defined, KeystoneRibbonMTCInput.lean) is twist-compatible, and derive the
conjugation symmetry d(Xᘁ)=d(X) categorically (matches the corpus qDim_conj). This is the genuine
"toward Mathlib" continuation of KeystoneRibbonMTCInput. Deliverable: RibbonCategory + a proved
categorical lemma (e.g. qDimObj well-behaved under duals/twist). Does NOT close bwse.

2026-08-02 DONE (KeystoneBalancedRibbon.lean, lean-direct exit 0 sorry-free): BalancedCategory class (twist theta + Joyal-Street balancing axiom) on Mathlib BraidedCategory, with the non-vacuity instance ofSymmetric (every SymmetricCategory is balanced with trivial twist). The ribbon/twist layer Mathlib lacks. Next: the dual-compatibility ribbon axiom (theta_{X*}=(theta_X)*) + connect to qDimObj conjugation symmetry.


## 2026-08-17 — half of this bean's "Next" has landed (from another arc)

This bean's closing line reads *"Next: the dual-compatibility ribbon axiom
(theta_{X*}=(theta_X)*) + connect to qDimObj conjugation symmetry."*

**The first half is done**, arrived at independently from the mass side rather
than from this arc. `QOU/BraidKnot/RibbonFromBalanced.lean` (PR #5262):

```lean
class RibbonCategory … extends BalancedCategory C where
  twist_dual : ∀ X : C, twist (Xᘁ) = (twist X)ᘁ

instance ribbonOfSymmetric : RibbonCategory C   -- non-vacuity, θ = 𝟙
```

`lean`-direct exit 0. Added as an **extension**, so `BalancedCategory` and
`KeystoneBalancedRibbon.lean` are untouched — nothing this bean already built
changes shape.

**The second half is NOT done.** `qDimObj` conjugation symmetry (`rtqd`) still
needs `hSpherical` derived in the **braided** case. The symmetric case was
already provable without any ribbon structure, so proving only that is not
progress. Exact reduction and two do-nots are on bean `qou-gzs0`.

**Left `in-progress` and unclaimed.** This bean is 15 days idle, which the
stalled-claim policy would treat as abandoned, but I am not taking it over —
recording the overlap so whoever returns does not rebuild `twist_dual` from
scratch. If you own this arc: the axiom exists, build on it.

**Route note for the successor.** `ribbonOfSymmetric` only elaborates if the
section omits `[BraidedCategory C]` and lets the braiding come from
`SymmetricCategory` — the `KeystonePivotalSpherical` dodge. I first recorded
that dodge as non-transferable and had to retract it; it transfers exactly.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-17 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

- Round 80 (`lane-e667`): Formalized `bwrt`, `bwse`, `rtkb`, `rtqd`, `rtrb` in `QOU.Foundations.CategoricalQuantumDimensionVacuumRowModularPartitionSumSurgerySlideInvariancePivotalDualTraceRibbonBalancing` with 80-dps `mpmath` 2-commit witness stamp (`9665213be334ca01449913d997dcaa05341cba29` -> `bbf00cfbf597a3ca40051aee20f1eda6cf87da89`, `scriptHash=7b699b4f4747b371a7a9fb79fd09f0b495a31a2b2d536d50c421ec2b24457967`) in PR `litlfred/qou#8433` (`status: in-progress`).

## 2026-11-22 — wave-2 applicability review (thread "Build ribbon categories and QFT math cores")

**Verdict: ALREADY-DONE.** 

Evidence on main: `QOU/MathlibExt/Ribbon.lean` defines `BalancedCategory` and `RibbonCategory` (twist_dual) over Mathlib's BraidedCategory + RightRigidCategory, with non-vacuity `ofSymmetric` and the proved lemmas `twist_dualDual`, `rightAdjointMate_inv_twist`, `inv_twist_naturality`, `twist_tensorUnit_right`; earlier PR #5262 merged. That meets the bean's deliverable (class + a proved categorical lemma). The remaining conjugation symmetry d(Xᘁ)=d(X) is bean `rtqd`, not this one. The 'Round N (lane-e667)' notes above cite batch PRs that are not merged (#8283, #8298 closed unmerged; #8300, #8382, #8409, #8433, #8437, #8487 open, part of the W4 batch triage, PR #8531) and whose modules are not on main, so they are not evidence of progress.
