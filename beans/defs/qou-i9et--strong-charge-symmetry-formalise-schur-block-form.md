---
# qou-i9et
$schema: bean/1.0.0
title: 'Strong charge symmetry: formalise Schur block form for Jimbo rep; production placement not equivariant'
status: in-progress
type: task
priority: normal
tags:
    - github-issue
created_at: 2026-12-13T21:33:02Z
updated_at: 2026-12-22T11:22:32Z
parent: qou-rtxm
targets:
    - 'conj:strong-charge-symmetric'
---

conj:strong-charge-symmetric. PR 14202 proves StrongChargeSymmetric for every readout built from weight-space traces (EquivariantReadoutChargeSymmetric.lean). Open: (1) Schur's lemma block form 1 (x) M for H_n(q) on (C^2)^{(x)n} is numerical only (Dec 3 probe); (2) production strong part uses a classical preferred-sublattice placement, not covered. Owner call needed on how to record the conjecture status.


2026-12-13 (PR 14202, 30b760f5f): Schur block form replaced by (H1) Delta(F) commutes with Hecke image and (H2) F^m: W_m -> W_-m bijective. Proved: intertwiner => equal weight traces => StrongChargeSymmetric; H1 on two strands (jimboR_comm_coprodE/F/KK). Open: H1 locality to n strands; H2 (q not a root of unity, Kassel VII). Keep open.

2026-12-13 ~00:10Z: H1 on n strands PROVED (HeckeCommutesCoproductEveryN.lean, PR 14202 c1f3df810). Plan for H2 (stated before work): on tower V^{⊗n}, Generic q: (a) U_q identity E F^k = F^k E + [k] F^{k-1}(q^{1-k}K - q^{k-1}K^{-1})/h from EFrel; (b) on Casimir block lambda, K-weights lie in {lambda-2i}; (c) E^m F^m on W_m = product of Casimir differences, units by casZ_sub_isUnit; hence F^m: W_m -> W_-m injective with left inverse, and by symmetry (swap) bijective.


## 2026-12-14 — H2 proved, both named inputs closed (PR 14202, commits 313f38f11, ccca703cf)
- QOU/Nuclear/LoweringBijectiveEveryN.lean: weightTrace_rev (commutant elements have equal traces on weights m and -m on V^{⊗n}, any CommRing, Generic q), weightTrace_rev_adjoin (algebra generated, e.g. Hecke words via H1), strongChargeSymmetric_tower (StrongChargeSymmetric for weight-trace readouts at weight n-z). lean-direct exit 0, no sorry.
- STILL OPEN (keep bean open): identification that the production strong readout is a weight-trace readout of Hecke elements. Owner call; nothing wired.

2026-12-14 01:20Z: the three n-strand tower files (HeckeCommutesCoproductEveryN, LoweringBijectiveEveryN, LoweringIntertwinerChargeSymmetry; proved, lean-direct exit 0) were taken off PR 14202 at 7d3fa81e6 because they are new T4/matrix-use crossings. They are kept in history at ccca703cf. TODO after 14202 merges: open a follow-up PR that restates them over Module.End (basis-free); if that is not tractable, raise an owner card asking for an admit.

2026-12-14: owner chose 'Rewrite tower without matrices'. PR #14232 (issue #14231) restores H1/H2/intertwiner over a ring-level Doubling abstraction (QOU/Core/TwoBlockUnits.lean); no Matrix token in the three files; ratchets clean. Identification with the production readout still owner-pending.



Also tracks GitHub issue https://github.com/litlfred/qou/issues/14114 (#14114: G4 production binding: identification vs choice; charge symmetry from the weight mirror), linked 2026-12-22 when the owner chose "File all of them".
