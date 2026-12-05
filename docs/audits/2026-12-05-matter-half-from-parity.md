# Preregistration: why matter is a half of Λ(V ⊕ W*)

Date: 2026-12-05. Written before any proof. Bean `qou-qvpl` (input 1 of `HyperchargeInputs`).
Scope: input 1 only. The neutral-line input (input 2) is worked by the Y = 1/3 thread.

## Setting

`F = V ⊕ W*`, five lines, line charges `y : Fin 5 → K`. A basis state of `Λ F` is a subset
`S ⊆ Fin 5` with charge `y_S = Σ_{i∈S} y_i`. The axiom data trivialise `Λ⁵F`
(`Λ²V ≅ 𝟙`, `Λ³W ≅ 𝟙`); a charge that preserves this has `Σ y_i = 0`.

## Literature read first

* Baez–Huerta, *The algebra of grand unified theories* (arXiv:0904.1556): one generation
  (with ν_R) is `Λ^even ℂ⁵`, the Spin(10) Weyl spinor; `Λ^odd ℂ⁵` is its conjugate.
  The half is taken as the definition of the chiral content, not derived.
* Furey, *Charge quantization from a number operator* (arXiv:1603.04078): one generation's
  colour content as a minimal left ideal of `ℂ ⊗ Cl(6) ≅ End Λ ℂ³`; the neutrino is the vacuum.
  The Fock space is the input; the ideal (a half) is chosen.
* Todorov–Dubois-Violette, *Superselection of the weak hypercharge and the algebra of the
  Standard Model* (arXiv:2010.15621): `Cl₁₀`, with chirality as the ℤ/2 grading and a projector
  onto the particle subspace. Particle versus antiparticle is the grading.
* Stoica, *The Standard Model algebra* (arXiv:1702.04336): leptons and quarks from Witt
  decomposition of `ℂℓ₆`; the two halves are matter and antimatter.
* Gresnigt, *Braids, normed division algebras, and Standard Model symmetries*
  (arXiv:1803.02202): Bilson-Thompson helon braids in `B₃` match the `Cl(6)` ideals; braid
  chirality matches the ideal, not the half.
* Berenstein–Zwicknagl, *Braided symmetric and exterior algebras* (arXiv:math/0504155): the
  braided exterior algebra of a module with Hecke-type braiding is flat, so it has the
  classical dimensions `C(n,k)`. This is the categorical candidate for `Λ F` in a braided
  category such as the QOU one.

None of these derives "matter is a half". All take the Fock space as given, and read the two
halves as matter and antimatter.

## Predictions (lemma statements, to be proved in Lean)

P1. **Complement is the antiparticle map.** `S ↦ Sᶜ` is a bijection from odd to even subsets,
    and `Σ y = 0` gives `y_{Sᶜ} = −y_S` for every `S`. (Expected true: `y_S + y_{Sᶜ} = Σ y`.)
    This is the whole-weight dual of Route A (owner ruling 2026-12-05: the dual flips T₃, B, Y).

P2. **Which half is the sign convention.** The charge multiset of `Λ^odd` at `y` equals that of
    `Λ^even` at `−y`. So with the sign fixed by N41 (`Q_e = −1`), choosing the odd half instead
    of the even half changes nothing observable. (Expected true, from P1.)

P3. **Fermion parity: exactly two blocks.** Pair moves `S ↦ S ∆ {i, j}` (`i ≠ j`; one fermion
    bilinear) preserve `|S| mod 2`, and they connect every two subsets of the same parity. So
    the bilinear (pair-creation) moves split `Λ F` into exactly two blocks, the halves.
    (Expected true; combinatorial shadow of the two irreducible `Spin(10)` summands.)

P4. **No smaller self-conjugate-free block.** A union of whole blocks that contains no state
    together with its antiparticle is exactly one half. (Expected true from P1 + P3:
    complement maps each block to the other.)

## What would stay open

If P1–P4 hold, input 1 reduces to: *one generation's states form the fermionic Fock space
`Λ(V ⊕ W*)` and its interactions are fermion bilinears.* That is the Fock-space input that
every reference above also assumes. Its categorical candidate is the braided exterior algebra
of `V ⊕ W*` (Berenstein–Zwicknagl); a QOU proof would need the antisymmetric eigenvalue on all
of `F ⊗ F`, which `2026-11-27-deriving-exterior-antisymmetry.md` shows the axioms do not yet force.

No measured values.

## Results (after proving)

All four predictions hold. Lean: `QOU/StandardModel/MatterHalfFromParity.lean`, checked with
`lean -DautoImplicit=false -s 65536` (exit 0); `#print axioms` on the main results gives
`propext, Classical.choice, Quot.sound` only, no `sorryAx`.

| Prediction | Lean | Verdict |
|---|---|---|
| P1 complement negates every charge and swaps the halves | `charge_compl`, `compl_mem_even_iff`, `even_eq_map_compl_odd` | proved |
| P2 odd half at `y` = even half at `−y` (charge multisets) | `odd_charges_eq_even_charges_neg` | proved |
| P3 pair moves keep parity and connect each half | `pairMove_parity`, `reachable_iff_same_parity` | proved |
| P4 only the halves are nonempty, self-conjugate-free unions of blocks | `selfConjugateFree_blocks` | proved |
| extra: even half has the vacuum and is a subalgebra, odd is not | `vacuum_mem_even`, `even_closed_disjoint_union`, `odd_not_closed` | proved |

## What this changes for `HyperchargeInputs`

Input 1 ("matter is `Λ^even(V ⊕ W*)`") splits into three parts:

1. *Matter is a half* is derived from two premises: interactions are fermion bilinears (P3: the
   halves are the only blocks) and matter contains no state together with its antiparticle
   (P1, P4). The antiparticle map is the Hodge complement, which is Route A's whole-weight dual.
2. *Which half* is the sign convention N41 (P2), not an input. This agrees with
   `yLodd_eq_neg_three_yQodd` in PR #11805, now for all sixteen states, not only `Q` and `L`.
3. *The Fock space* `Λ(V ⊕ W*)` with bilinear interactions stays open. It is the common input of
   every reference above. Categorical route: the braided exterior algebra of `V ⊕ W*`
   (Berenstein–Zwicknagl), which needs the antisymmetric eigenvalue on all of `F ⊗ F`.

The class `HyperchargeInputs` is not changed: it does not mention the half, because the half is
built into the definitions of `yQ`, `yL`. Its Conditional status is unchanged.
