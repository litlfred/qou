# Drinfeld's Theorem A in Lean

**Date:** 2026-12-24. **Bean:** `qou-0klr`. **Scope:** Lean and this note. No paper text, compute or scored value
changes, and no measured value enters.

**Source.** V. G. Drinfeld, *On quasitriangular quasi-Hopf algebras and on a group that is closely connected with
Gal(Q̄/Q)*, Leningrad Math. J. 2 (1991), 829–860. Theorem A says, for `R = exp(ht/2)`: there is `Φ` that satisfies the
invariance (1.1), pentagon (1.2), counit (1.4) and hexagon (1.6) conditions, and it is unique up to a twist (1.11) by a
symmetric invariant. The antipode is not part of it.

## What is proved
Files: `QOU/BraidsAndKnots/HAdicDrinfeld/TheoremA/`. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.

| Statement | Name |
|---|---|
| Existence when `c^N = 0` | `exists_isAssociator` |
| Uniqueness up to twist when `c^N = 0`, with an explicit twist | `isAssociator_unique` |
| A twist of a solution is a solution | `isAssociator_twist_ofLie` |
| The explicit twist commutes with a change of base ring | `envMap2_twistSeq` |
| Existence of one compatible family over a tower with `c_n^n = 0` | `exists_compatible_isAssociator` |
| Uniqueness of compatible families up to a compatible twist, for solutions `≡ 1` modulo `c` | `compatible_isAssociator_unique` |
| The units of `U(L)` and of `U(L)^{⊗3}` are scalars, for `L` with a basis over a domain | `exists_algebraMap_eq_of_mul_eq_one`, `tensor_exists_algebraMap_eq` |
| A solution is `1` modulo `c`, when `c` generates a prime ideal and `L` has a basis | `sub_one_mem_Lev` |
| **Theorem A**: existence, uniqueness and converse, with no hypothesis on `Φ` | `theoremA_tower` |
| Theorem A for a Lie algebra `𝔤` over a domain `K ⊇ ℚ`, with the constant deformation `𝔤[[h]]` | `theoremA_constant` |

The last four rows are in the Leitner package (`Leitner2005/RingTheory/GroebnerShirshov/UEAUnits.lean`,
`UEATensorUnits.lean`, `Leitner2005/HAdic/AssociatorNormalised.lean`,
`Leitner2005/HAdic/ConstantDeformation.lean`), because it holds the Poincaré–Birkhoff–Witt theorem.
In the other rows the base is any commutative ℚ-algebra, and the Lie algebra is any Lie algebra over it: no field, no
basis and no freeness. The formal parameter is the tower `k[h]/(h^n)`, and a compatible family is an element of the completed
algebra.

## Why it holds
**Existence.** A rational associator series exists (`exists_formal_rational_associator`, already on main). Substitute
`c·(Δ⊗id)t` and `c·t₂₃` for its two letters. Each relation of the series becomes the matching relation in `U(L)^{⊗3}` or `U(L)^{⊗4}`.
Words of length `n` vanish when `c^n = 0`, so one series gives all levels at once.

**Uniqueness.** Let two solutions agree modulo `c^m`. Their difference there is a cocycle of the coproduct complex
of `U(L)`, killed by the counit conditions and symmetric by the hexagons. The Eulerian projections of `U(L)` give an
explicit contracting homotopy, so the difference is the coboundary of a symmetric invariant, and a twist by it makes
the solutions agree modulo `c^(m+1)`. After `N` steps they are equal. The homotopy uses only the operations of
`U(L)` and rational numbers, so every map of base rings carries the twist to the twist, which gives the tower.

**A solution is 1 modulo `c`.** The basis of sorted words identifies `U(L)` with polynomials as a module, and a product
of two elements has as its top part the product of the two top parts, because reordering a word only adds shorter
words. Over a domain the degrees therefore add, so a unit has degree zero and is a scalar. The algebra `U(L)^{⊗3}` sits
inside `U(L⊕L⊕L)`, so its units are scalars too. Modulo `c` a solution is such a unit, and the counit condition makes
the scalar 1. This is Drinfeld's own argument (Remark, p. 831).

## What is not proved
- The completed tensor powers are not built as one object; the statement is about compatible families.
- Theorems A″ (as stated in the paper) and B are not claimed.

## Tag corrected
`FormalBridgeA.DrinfeldKohnoCited` carried the tag of Theorems A and B. It is a comparison of two braidings and is
proved separately (`DrinfeldKohnoThree.drinfeldKohnoCited`). The tag is removed there.
