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

## 2026-12-23, 02:40Z
Proved in Lean on `claude/project-thread-7txkb2` (no PR yet; no sorry; axioms propext, Classical.choice, Quot.sound):
- `OrbitArgument.StdSimplices.homologyMap_bijective`: a group G acting on an acyclic invariant clique complex whose simplices up to G are the standard simplices of a second clique complex (acyclic in lengths ≥ 2); if a subgroup B fixes the standard vertices and H_t(B) → H_t(G_σ) is bijective for every standard simplex σ and t ≤ n, then H_q(B) → H_q(G) is bijective for q ≤ n. Any coefficients with H_t(B) flat. Any number of orbits.
- `groupHomology.OrbitData.permMap_bijective`: homology with coefficients in a permutation module with any number of orbits.
- `InvariantComplex` (the complex of simplices as representations, any group), `IntervalComplex.acyclic` (index sequences a₀ ≤ ⋯ ≤ a_k ≤ a₀ + N).
The Milnor-Moore thread adds: 1 in κ(x ⊗ 1) is the canonical class of H_0; a lemma for the exchange (G × G') × (H × H') → (G × H) × (G' × H').
Remaining, the largest part: the orbits of GL_N(R[1/p]) (det of valuation 0) on chains of lattices are the index sequences. This needs, for a Dedekind domain: lattices agreeing with R^N away from p are determined by their localisation at p; elementary divisors over the DVR R_p (Mathlib has Smith normal form over PIDs); lifting from GL_N(R/p^m) to GL_N(R) (elementary matrices); and I ⊕ J ≅ R ⊕ IJ for ideals (not in Mathlib: no Steinitz theorem). Then Künneth, the determinant direction, and the directed union over S.
