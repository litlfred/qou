import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# An invariant functional has vanishing twisted averages

`conj:bring-factorization-homology-s5-action` asks for a functional `ω` on the quantum character
variety of Bring's surface that is invariant under `S₅` (property 1) and whose twisted averages
`T_k(γ) = Σ_{j<5} ζ^{-jk} ω(c^j · W_γ)` over a `5`-cycle `c` have ratios equal to period ratios
(property 3).

Property 1 alone forces `T_k(γ) = (Σ_{j<5} w^j) ω(W_γ)` with `w = ζ^{-k}` (`twisted_average_eq`),
and for a fifth root of unity `w ≠ 1` in a domain that sum is `0` (`geom_five_eq_zero`). So every
twisted average with `k ≢ 0 (mod 5)` vanishes (`twisted_average_eq_zero`), for every curve, at
every `q`, and in the classical limit. Its ratios are `0` or undefined, so they cannot be the
nonzero period ratios: properties 1 and 3 are incompatible as stated.

General: any monoid `M` acting on any type `X`, any commutative ring `R` for the sums.
-/

set_option autoImplicit false

namespace QOU.QGeometricLanglands.BringTwistedAverages

open Finset

variable {M X R : Type*} [Monoid M] [MulAction M X] [CommRing R]

/-- The twisted average of `x` along `c` with weight `w`. -/
def twistedAverage (ω : X → R) (c : M) (w : R) (x : X) : R :=
  ∑ j : Fin 5, w ^ (j : ℕ) * ω (c ^ (j : ℕ) • x)

/-- For an invariant functional the twisted average is the geometric sum times `ω x`. -/
theorem twisted_average_eq (ω : X → R) (c : M) (hω : ∀ g : M, ∀ x : X, ω (g • x) = ω x)
    (w : R) (x : X) :
    twistedAverage ω c w x = (∑ j : Fin 5, w ^ (j : ℕ)) * ω x := by
  unfold twistedAverage
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hω]

/-- `1 + w + w² + w³ + w⁴ = 0` for a fifth root of unity `w ≠ 1` in a domain. -/
theorem geom_five_eq_zero [IsDomain R] (w : R) (h5 : w ^ 5 = 1) (h1 : w ≠ 1) :
    ∑ j : Fin 5, w ^ (j : ℕ) = 0 := by
  have hs : ∑ j : Fin 5, w ^ (j : ℕ) = 1 + w + w ^ 2 + w ^ 3 + w ^ 4 := by
    simp [Fin.sum_univ_five]
  rw [hs]
  have hprod : (w - 1) * (1 + w + w ^ 2 + w ^ 3 + w ^ 4) = 0 := by
    linear_combination h5
  rcases mul_eq_zero.1 hprod with h | h
  · exact absurd (sub_eq_zero.1 h) h1
  · exact h

/-- **Every nontrivial twisted average of an invariant functional vanishes.** -/
theorem twisted_average_eq_zero [IsDomain R] (ω : X → R) (c : M)
    (hω : ∀ g : M, ∀ x : X, ω (g • x) = ω x) (w : R) (h5 : w ^ 5 = 1) (h1 : w ≠ 1) (x : X) :
    twistedAverage ω c w x = 0 := by
  rw [twisted_average_eq ω c hω, geom_five_eq_zero w h5 h1, zero_mul]

/-- The untwisted average is five times the value. -/
theorem twisted_average_one (ω : X → R) (c : M) (hω : ∀ g : M, ∀ x : X, ω (g • x) = ω x)
    (x : X) : twistedAverage ω c 1 x = 5 * ω x := by
  rw [twisted_average_eq ω c hω]
  norm_num

end QOU.QGeometricLanglands.BringTwistedAverages
