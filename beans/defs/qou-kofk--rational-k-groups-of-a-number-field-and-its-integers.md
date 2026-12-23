---
# qou-kofk
$schema: bean/1.0.0
title: Compare the rational K-groups of a number field with those of its ring of integers, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-23T01:09:49Z
updated_at: 2026-12-23T01:09:49Z
parent: qou-g7f9
---

Item 8 of qou-g7f9 (issue #17599). prop:borel-partial-resolution states Borel's ranks for K_(2n-1)(F); `KTheory.BorelRankTheorem F` is about the ring of integers.

Target: for m >= 2 the map `RationalK (𝓞 F) m -> RationalK F m` is bijective, for every number field F.

## Claimed
Session https://claude.ai/code/session_01Qmmkt7AzQgyMqDFTWau7EB, project thread "Prove homological stability for GL_N". Provisional: the lead thread was told and may redirect. No PR before an owner card.

## Route (a plan; nothing is proved)
GL(F) is the directed union of GL(O_S) over finite sets S of primes. Add one prime p at a time: GL_N(O_S[1/p]) acts on the lattices at p, with stabilisers commensurable to GL_N(O_S). If these stabilisers have the same stable rational homology, the only new class is in degree 1. Input needed: Borel's stable theorem for every subgroup commensurable with GL_N(O_F).

## Done when
The target is a theorem on main with no sorry, no new axioms and no hypothesis that is not itself proved.

## 2026-12-23, 01:50Z
Proved in Lean (branch `claude/project-thread-7txkb2`, commit 9f5afffe6b, no PR yet): `LatticeComplex.acyclic`, the complex of lattices at an ideal is acyclic, for any commutative ring, ideal, module and base submodule; prism homotopies in `MathlibExt/ListPrism.lean`. Literature anchor: Borel and Serre, Topology 15 (1976). The hypothesis from the main line must include compatibility with conjugation by GL_N(K). Plan and sizes: /mnt/project-files/gln-stability/number-field-step.md.

## 2026-12-23, 01:45Z. Künneth claimed here
The Milnor-Moore thread (bean qou-mmpc) has not started Künneth and hands it to this bean; both need it. Statement agreed with them: the cross product κ : H_i(G;k) ⊗ H_j(H;k) → H_{i+j}(G × H;k) for any commutative ring k (shuffle map), natural, with κ(x ⊗ 1) = inl_* x and κ(1 ⊗ y) = inr_* y, associative, graded commutative under the swap, and bijective in total degree n when k is a field. Pinned Mathlib has neither Künneth nor Eilenberg-Zilber.
Order: the orbit argument for the lattice complex (several orbits, infinite direct sums of permutation modules), then Künneth, then GL_N on lattices and strong approximation, then the determinant direction.
