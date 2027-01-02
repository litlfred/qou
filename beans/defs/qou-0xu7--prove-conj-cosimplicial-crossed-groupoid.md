---
# qou-0xu7
$schema: bean/1.0.0
title: 'Prove conj:cosimplicial-crossed-groupoid (jet/descent maps form a cosimplicial crossed groupoid)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - lifting-and-descent
created_at: 2026-12-11T19:35:46Z
updated_at: 2027-01-02T15:23:55Z
parent: b9cj
targets:
    - 'conj:cosimplicial-crossed-groupoid'
    - 'rem:ccg-cosimplicial-identities-remark'
    - 'prop:tangent-cosimplicial-group'
---

Owner standing rule 2026-12-11 (verbatim "Yes, standing rule (Recommended)"), rule 1: no real proof -> conjecture with a tracking bean. prop:cosimplicial-crossed-groupoid is now conj:cosimplicial-crossed-groupoid (folio/quantum-observable-universe/lifting-and-descent/cosimplicial-crossed-groupoid.ts, branch claude/rc-drain-oth3-2026-12-11). The Lean cosimplicial_crossed_groupoid_exists only inhabits a structure with PUnit crossed modules; the narrative argument shows the crossed module at each level and sigma^j delta^j = id (from r o l = id), but not the coface-coface and mixed identities (composites of two prolongation steps have no comparison), and descent is multiplicative only on the block-diagonal subalgebra, so the codegeneracies are not yet shown to be morphisms of crossed groupoids. Note: rem:ccg-cosimplicial-identities-remark asserts every identity reduces to disjoint-support commutation or r o l = id; reconcile it with the proof block.

## Task

Define jet prolongation and the brane tower in Lean (or on paper first), prove the cosimplicial identities for the composite cofaces/codegeneracies, and that they respect the crossed structure; build the object with Mathlib's CosimplicialObject.

## Done when

The conjecture is proved with a narrative proof and non-vacuous Lean, and returns to a proposition by owner card.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: PR #14476 (merged) moved the block's definition ccg-cosimplicial-identities next to the conjecture; the conjecture itself is unchanged.
Theme: structural carriers and constructions (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed. The tangent tower is now constructed in Lean (qou-nfn4), so the identities can be tested on its actual maps.

2026-12-22: obstruction found, on the branch of this thread (owner cards pending). `MathlibExt/TangentComonad.lean`: with cofaces acting on the tower by l and codegeneracies by r, the mixed identity sigma^1 delta^0 = delta^0 sigma^0 on level one reads r_2 l_2 = l_1 r_1 and holds iff Omega^1 = 0 (`tower_mixed_identity_iff`), whatever the Cech component (`no_cosimplicial_of_kaehler`). So the conjecture as worded fails for every A with nonzero differentials. What holds instead: T is a comonad on commutative Hopf algebras with counit r and d a -> d(l a) + l(d a) (`retr_comp_lift₂`, `map_retr_comp_lift₂`, `lift₂_coassoc`, `lift₂Hom`), so [n] -> T^{n+1}G is a cosimplicial group with zero sections as cofaces and T^2G -> TG (sum of the two projections) as codegeneracies. Independently reviewed. Next: owner decides whether to restate the conjecture with these maps.

2026-12-22, later: `MathlibExt/TangentSimplicial.lean`: `TangentAlgebra.tangentComonad` is a comonad on commutative Hopf algebras, its iterates are the tower, and all six families of simplicial identities are proved for the iterates of any comonad.

2026-12-22: draft PR #17438 (issue #17437) opened after the owner card "Open PR, correct the metric". Merging needs its own card.

2026-12-22: owner card "Restate with the working maps". In draft PR #17438: prop:tangent-cosimplicial-group proved; the lift to gerbes stays conjectural (triple at level 0 given, higher ones chosen), so this bean stays open. A reviewer suggests that for commutative A, pushing the level-0 cocycle along zero sections may prove the lift: try next.

2026-12-22, evening: the commutative case is proved, on a local branch (patch `/mnt/project-files/twisted-cocycle-lift-2026-12-22/twisted-cocycle-lift.patch`; owner card pending). `MathlibExt/CosimplicialTwistedCocycle.lean`: `TangentAlgebra.exists_cosimplicial_lift` (a twisted cocycle for G, pushed along the zero sections with the same twist, is carried strictly by every coface and codegeneracy) and `TangentAlgebra.existsUnique_const` (strictly compatible points come from exactly one point of G). Independently reviewed, wording applied. Still open: q != 1 (noncommutative coordinate algebra, no tangent tower), the identification of Aut_C(A_n) with points of a structure group, and how the 2-morphisms a_ij^(n) on double overlaps correspond to twists on triple overlaps.

2026-12-22: owner card "Merge both, with both additions": the lift is in PR #17438 (head 3f742049de), with the merge steward. The bean stays open for q != 1.

2026-12-22: PR #17438 merged 21:45Z (d2e1eaf5480d), so the commutative case and the twisted cocycle lift are on main. Open: q != 1.

2027-01-02: Items 1 and 2 are settled over overlaps with commutative functions. Open over overlaps with non-commutative functions. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).

2027-01-02: PR #22910 is merged: prop:cosimplicial-crossed-groupoid is proved for gerbes given by descent data on a cover (audit docs/audits/2027-01-02-cosimplicial-crossed-groupoid.md). Quantum group gerbes over overlaps with non-commutative functions are outside the statement. Thread 'Settle the foundations and Bring conjectures'.
