---
# qou-kofk
$schema: bean/1.0.0
title: Compare the rational K-groups of a number field with those of its ring of integers, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-23T01:09:49Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
targets:
    - 'prop:borel-partial-resolution'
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

## 2026-12-23, 04:30Z
Proved in Lean on `claude/project-thread-7txkb2` (no PR yet; no sorry; axioms propext, Classical.choice, Quot.sound; no Matrix, no classical, no field binder):
- `LatticeOrbitArgument.homologyMap_bijective`: O a local ring with maximal ideal (ϖ), ϖ not a unit, K = O[1/ϖ] with O → K injective, G ≤ Aut_K(K^N) with det in Oˣ and containing transvections ϖ²-close to any given one. B = the elements fixing every standard lattice. If H_t(B;k) → H_t(H;k) is bijective for t ≤ n and every H ≥ B fixing some standard lattice, and H_t(B;k) is flat, then H_q(B;k) → H_q(G;k) is bijective for q ≤ n.
- On the way: `LatticeOrbitArgument.stdSimplices` (every chain of lattices is a G-translate of exactly one chain of standard lattices), `LatticeOrbits.exists_act_std`, `LatticeFlags.exists_act_chain`, `LocalLattice.eq_of_map_std_eq` (index via det), `FlagBasis.exists_elem_map_chain`, `CoordTransvection.exists_mem_elem` (Gaussian elimination over a local ring).
The plan of 02:40Z (global lattices, Steinitz) is replaced by local lattices over O = R_p, which needs none of it.
Remaining: the application layer (G = Γ₀ ⊂ GL_N(R[1/u]) inside Aut(F^N); density of R[1/u]; the stabiliser hypothesis from Borel's theorem for commensurable subgroups), Künneth, the Wang sequence (also asked for by the Milnor-Moore thread), the determinant direction, the directed union.

## 2026-12-23, Wang comparison done

- `MathlibExt/WangSequence.lean` (commit d98a61fbbd): the exact sequence
  0 → k[ℤ] → k[ℤ] → k → 0 of G-representations (`Wang.shortExact`), Shapiro
  H_n(ker q) ≅ H_n(G; k[ℤ]) (`Wang.shapiro_bijective`), and the comparison
  `Wang.homologyMap_bijective_of_comp_eq` (any commutative ring k). No sorry; axioms
  propext, Classical.choice, Quot.sound. Told the Milnor-Moore thread (qou-mmpc).
- Next: application layer (Γ₀ ⊂ GL_N(R') over O = R_p, hdet, hG, Borel hypothesis),
  determinant direction via Wang, directed union, then Künneth for qou-mmpc.

## 2026-12-23, 06:10Z. The target is proved, with Borel's stability as its only hypothesis
On `claude/project-thread-7txkb2` (head after merge of main bd42d0a383; no PR yet, owner card open; no sorry; axioms propext, Classical.choice, Quot.sound; no Matrix, no classical, no field binder in MathlibExt):
- `NumberFieldK.rationalK_bijective` (QOU/Transcendental/MathlibExt/RationalKNumberField.lean): for a number field F with `[DecidableEq F]` and m ≥ 2, `rationalKMap (algebraMap (𝓞 F) F) m : RationalK (𝓞 F) m → RationalK F m` is bijective, given `NumberFieldK.ArithmeticStability F`: for 1 ≤ q and 16q + 2 ≤ N, an inclusion Γ' ≤ Γ of subgroups of GL_N(F) commensurable with GL_N(𝓞 F) is an isomorphism on H_q(-; ℚ). That is the statement of `MathlibExt.GeneralLinear.stable_homologyMap_inclusion_bijective` (de Rham thread, not on main yet). `NumberFieldK.nonempty_rationalK_equiv` gives `Nonempty (RationalK F m ≃ₗ[ℚ] RationalK (𝓞 F) m)` for the Borel thread.
- General form, `LatticeFamily.rationalK_bijective_of_commensurable` (MathlibExt/LatticeCongruence.lean): any Dedekind domain with finite residue fields and its fraction ring.
- Route as proved: induction over primes inside the groups Γ₀(S, D) of lattice data (LatticeFamily*, the orbit argument at one prime), the directed union over finite S (`LatticeFamily.bijective_univ`), the determinant step h ↦ diag(h, det h⁻¹) on primitive classes (GLTower, AbelianPrimitives), GL_N(R) as the lattice-preserving group (DedekindGL), commensurability of the groups of standard data with GL_N(R) through congruence subgroups (LatticeCongruence), transport FractionRing (𝓞 F) ≅ F (RationalKNumberField).
- Remaining for "Done when": the de Rham theorem on main, then discharge the hypothesis.

## 2026-12-23 update: general form, all merge checks clean

Moved the corollary to `MathlibExt/RationalKFractionField.lean` (namespace `FractionFieldK`), head ef5e7d6c3f38: for a Dedekind domain R that is a finite free ℤ-module and any fraction field K of R, `nonempty_rationalK_equiv : Nonempty (RationalK K m ≃ₗ[ℚ] RationalK R m)` for m ≥ 2, from `ArithmeticStability R K` alone. Number fields: R := 𝓞 F, K := F (instances resolve). Strangler ratchet clean (the Transcendental crossing is gone). Remaining: discharge `ArithmeticStability` from the de Rham thread's theorem once its files reach main; owner card for the PR.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-g7f9` to nearest legal ancestor `qou-pcit` (`task` cannot have a `task` parent).
