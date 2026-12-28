---
# qou-swcp
$schema: bean/1.0.0
title: "One Lean theorem stating every item: algebra pages of lifting-and-descent"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T22:05:00Z
updated_at: 2026-12-28T01:04:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). lean.ref of these pages names one of several items: sweedler-hopf-algebra, sweedler-frobenius-nakayama, sweedler-antipode-from-frobenius, noncommutative-jet, jet-no-bialgebra-primitive, jet-no-bialgebra-group-like, gm-automorphisms, gm-formal-group-law, crossed-module-inertia-central.

## Done when
- [x] Each page has one Lean theorem that states all of its items; anything missing is proved.
- [x] Second reading (signed 2026-12-27, on one clause); owner card; merged.

2026-12-27: issue #21038; head 81a7bf26b6702f5756c6231c8fd40774e02ca9e5; second reading and owner card asked.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 81a7bf26b6. All nine theorems and what they import from this repository were compiled from source; they use at most propext, Classical.choice, Quot.sound.

**gm-automorphisms.** The new hypothesis is right (a domain and a local ring have only the idempotents 0 and 1), and so are the four parts and the proof. In part 4, u_m u_n = u_{m+n}, Δu₁ = u₁ ⊗ u₁, and the coefficient 1 − e of q⁰ is neither 0 nor 1.

One clause to add: part 4 names the map q ↦ (1 − e) + eq, but the last conjunct of `gm_endomorphisms` only says that some endomorphism φ exists. It should also state φ(T 1) = (1 − e)·1 + e·T 1 (the proof has it as `hφ`), and φ(T 1) ≠ 0, since the page asks p ≠ 0 of a group-like element.

**The other eight pages**: every numbered item has its conjunct, with the hypotheses of the page: sweedler-hopf-algebra, sweedler-frobenius-nakayama, sweedler-antipode-from-frobenius, noncommutative-jet, jet-no-bialgebra-primitive, jet-no-bialgebra-group-like, gm-formal-group-law, crossed-module-inertia-central. H₄ is the quotient of the free algebra by the three relations, so it is the presented algebra of the page.

Suggestions, not conditions: `inertia_central` and `crossed_module_inertia_central` are the same statement with the same proof, both new, so one can go. The opening of noncommutative-jet says that the kernel of the multiplication is in general not an ideal; this is true, but no conjunct states it.
- 2026-12-27: signed by the second reader on one clause, now in: gm_endomorphisms names the exceptional map and says it is not zero. Head 25e323aefaa4, PR for issue #21038.

Merged as PR #21055 on 2026-12-28.
