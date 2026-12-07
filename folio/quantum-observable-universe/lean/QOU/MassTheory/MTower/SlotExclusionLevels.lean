import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.HeckeSignChannelIsFermi

/-!
# N20 attack: the exclusion slot is the sum over sets of distinct levels (q-Pauli bridge)

Register choice N20 (slot totality / positivity) selects the exclusion slot
`E(x) = ∏_m (1 + x K_m)` over the bosonic slot `∏_m (1 - x K_m)⁻¹`. This file records the part of
that selection that is a theorem, and names the part that is not.

* `exclusion_product_eq_sum_subsets`: the finite-level exclusion product is the sum over **subsets**
  of levels (no level repeated), each subset `s` weighted `x^|s| ∏_{m ∈ s} K_m`. Over any
  commutative ring. (The bosonic product is the sum over multisets.)
* `sign_channel_same_level_vanishes`: in the `-q⁻¹` channel of the Jimbo braiding (the channel N35
  assigns to every matter pair) a pair state has zero coefficient on two equal labels, for every
  `q` with `q`, `q² + 1` units. This is `HeckeSignChannelIsFermi.sign_iff`, restated for the slot
  reading.

## What this does and does not give

Subsets-of-distinct-labels *is* the exclusion statistic, and the sign channel excludes equal
labels, so **if** slot sites are labels of one-strand states carrying the Jimbo braiding, then
N35 gives the exclusion slot and N20 is not needed. The identification "slot site `m` = strand
label `m`" is not proved here: the slot levels are the `K`-weights `q^{-(2m+1)}` of the Verma
module `M(-ρ)`, and `v_m ⊗ v_m` is an eigenvector of the Verma `R`-matrix only for `m = 0`. So the
result is **Conditional** on that identification, which is the precise missing input.

No `sorry`, no axiom, no measured input.
-/

set_option autoImplicit false

namespace QOU.MTower.SlotExclusionLevels

open Finset

/-- The exclusion product over the first `L` levels is the sum over sets of distinct levels. -/
theorem exclusion_product_eq_sum_subsets {R : Type*} [CommRing R] (K : ℕ → R) (x : R) (L : ℕ) :
    ∏ m ∈ range L, (1 + x * K m)
      = ∑ s ∈ (range L).powerset, x ^ s.card * ∏ m ∈ s, K m := by
  rw [Finset.prod_one_add]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Finset.prod_mul_distrib, Finset.prod_const]

/-- Two strands on the same label are excluded in the `-q⁻¹` channel of the Jimbo braiding. -/
theorem sign_channel_same_level_vanishes {K : Type*} [CommRing K] {n : ℕ} {q : K}
    (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) {f : Fin n → Fin n → K}
    (hf : QOU.EightfoldWay.HeckeSignChannelIsFermi.IsSignState q f) (k : Fin n) :
    f k k = 0 :=
  ((QOU.EightfoldWay.HeckeSignChannelIsFermi.sign_iff hq h2 f).1 hf).1 k

end QOU.MTower.SlotExclusionLevels
