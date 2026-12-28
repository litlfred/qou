---
# qou-elve
$schema: bean/1.0.0
title: "One Lean theorem stating every item: six pages (Hecke action on the Bring cone, fibre-functor gerbe, triality, observable quotient, cube summands, loop value)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T03:35:00Z
updated_at: 2026-12-28T03:35:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21160. Pages hecke-action-bring-cone, fibre-functor-gerbe, colour-triality-selection, fundamental-object-simple-observable-quotient, fibre-functor-cube-no-singlet, universe-with-given-loop-value.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over an ordered commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 07a804a1af, on one clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 07a804a1af: the six pages against their theorems, with the definitions used. The six files and the files that import them compile; axioms propext, Classical.choice, Quot.sound. Signed on one clause.

**Clause: hecke-action-bring-cone, item 3.** The page says that H_5(Q) acts on P/(e_1, e_2, e_3). For an action of an algebra over R the operators must be R-linear, and the theorem states only that they are additive and commute with the e_k. Please add that T_i(g f) = g T_i(f) for every symmetric g, which includes the constants, or R-linearity itself. Both follow from `T_symm_mul`; a compiled proof is in the project files as second-readings/hecke-operators-symmetric-linear.lean.

**A file to look at.** Commit 1a9bf2a864 removes hecke-action-bring-cone.qa.json, which held a review of 2026-12-18. The attestation file has the reviews of 2026-12-23 and 2026-12-28 but not that one. Please keep it, in the attestation file or in fsh-guts.

Checked on the other five:
- Given loop value: the objects are the pairs (0, A), (0, Ad A) and (1, 𝟙), the volume form and the coform are the cap and the cup, and X ↦ (0, X) is a functor that is bijective on morphisms. The four conditions of item 1 are the fields of the structure that `universeOfUnit` builds, and chirality is separate, as on the page.
- Gerbe: composition in Aut agrees with the convention of the page (g_jk g_ij is g_ij followed by g_jk).
- Observable quotient, three strands, triality: every item is stated.

**Clause settled, read at 989fda0c5e.** `hecke_action_bring_cone` states linearity over the symmetric polynomials and over R. It compiles; axioms propext, Classical.choice, Quot.sound. The review of 2026-12-18 is in the attestation file. No other page or Lean text of this work has changed since 07a804a1af.

Merged, PR #21193 (2026-12-28).
