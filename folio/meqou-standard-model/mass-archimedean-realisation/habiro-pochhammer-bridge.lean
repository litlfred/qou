import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.Ring

/-!
# Habiro–Markov bridge: Pochhammer factorisation and weighted Habiro average ratio

Over any commutative ring `R`, setting `q = u²` gives:

1. `one_sub_sq_factor` / `pochhammer_factor`: `1 - q^k = (1 - u^k)(1 + u^k)` for all `k`.
2. `HabiroPochhammerBridge`: `(q;q)_m = (u;u)_m · ∏_{k=1}^m (1 + u^k)`.
3. `habiro_weighted_sum_factorization`: for arbitrary Habiro coefficients `a : ℕ → R`
   and truncation order `M : ℕ`,
   `∑_{m=0}^M a_m (q;q)_m = ∑_{m=0}^M (a_m (u;u)_m) · ∏_{k=1}^m (1 + u^k)`.
4. `habiro_weighted_average_ratio_ring_inverse` & `habiro_weighted_average_ratio_cleared`:
   writing `D = ∑_{m=0}^M a_m (u;u)_m`, the Habiro-weighted average ratio
   `(∑ a_m (q;q)_m) · D⁻¹ = ⟨∏_{k=1}^m (1 + u^k)⟩_Hab` holds over any `[CommRing R]`
   using `Ring.inverse` (and in cleared-denominator form without any unit assumption).
5. `habiro_pochhammer_bridge_complete`: bundles all four clauses for
   `prop:habiro-pochhammer-bridge`.

## References

-- Ref: [habiro2000] RIMS Kōkyūroku 1172 (2000), 34–43 (unrefereed; no DOI)
-- Ref: [jones1987] Jones, "Hecke algebra representations of braid groups and link polynomials"
-/

set_option autoImplicit false

namespace QOU.BraidKnot

open Finset

variable {R : Type*} [CommRing R]

/-- The fundamental factorisation: `1 - u² = (1 - u)(1 + u)`. -/
theorem one_sub_sq_factor (u : R) : 1 - u ^ 2 = (1 - u) * (1 + u) := by ring

/-- For `q = u²`, `1 - q^k = (1 - u^k)(1 + u^k)`. -/
theorem pochhammer_factor (u : R) (k : ℕ) :
    1 - (u ^ 2) ^ k = (1 - u ^ k) * (1 + u ^ k) := by ring

/-- The Pochhammer product factorises:
    `Π_{j=1}^{m} (1 - q^j) = Π_{j=1}^{m} (1 - u^j) · Π_{j=1}^{m} (1 + u^j)`
    when `q = u²`. -/
theorem HabiroPochhammerBridge (u : R) (m : ℕ) :
    (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1))
    = (Finset.range m).prod (fun j => 1 - u ^ (j + 1))
      * (Finset.range m).prod (fun j => 1 + u ^ (j + 1)) := by
  rw [← Finset.prod_mul_distrib]
  congr 1
  ext j
  exact pochhammer_factor u (j + 1)

/-- The `a_m`-weighted Habiro sum factorises term by term:
`∑_{m=0}^M a_m (q;q)_m = ∑_{m=0}^M (a_m (u;u)_m) · ∏_{k=1}^m (1 + u^k)`. -/
theorem habiro_weighted_sum_factorization (u : R) (a : ℕ → R) (M : ℕ) :
    ∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1)) =
      ∑ m ∈ Finset.range (M + 1),
        (a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) *
          (Finset.range m).prod (fun j => 1 + u ^ (j + 1)) := by
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [HabiroPochhammerBridge u m, mul_assoc]

/-- Cleared-denominator Habiro-weighted average ratio identity over any `[CommRing R]`. -/
theorem habiro_weighted_average_ratio_cleared (u : R) (a : ℕ → R) (M : ℕ) :
    (∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1))) *
      (∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) =
    (∑ m ∈ Finset.range (M + 1),
        (a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) *
          (Finset.range m).prod (fun j => 1 + u ^ (j + 1))) *
      (∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) := by
  rw [habiro_weighted_sum_factorization]

/-- Division-free (`Ring.inverse`) Habiro-weighted average ratio identity:
`(\sum a_m (q;q)_m) · (\sum a_m (u;u)_m)⁻¹ = ⟨∏_{k=1}^m (1 + u^k)⟩_Hab`. -/
theorem habiro_weighted_average_ratio_ring_inverse (u : R) (a : ℕ → R) (M : ℕ) :
    (∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1))) *
      Ring.inverse
        (∑ m ∈ Finset.range (M + 1),
          a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) =
    (∑ m ∈ Finset.range (M + 1),
        (a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) *
          (Finset.range m).prod (fun j => 1 + u ^ (j + 1))) *
      Ring.inverse
        (∑ m ∈ Finset.range (M + 1),
          a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) := by
  rw [habiro_weighted_sum_factorization]

/-- **Complete `prop:habiro-pochhammer-bridge` bundle** over any commutative ring `R`:
packages (1) `1 - (u²)^k = (1 - u^k)(1 + u^k)`, (2) the Pochhammer product factorisation
`(q;q)_m = (u;u)_m ∏_{k=1}^m (1 + u^k)`, (3) the `a_m`-weighted Habiro sum identity, and
(4) the `Ring.inverse` and cleared-denominator Habiro-weighted average ratio identities. -/
theorem habiro_pochhammer_bridge_complete (u : R) (a : ℕ → R) (M : ℕ) :
    (∀ k : ℕ, 1 - (u ^ 2) ^ k = (1 - u ^ k) * (1 + u ^ k)) ∧
    (∀ m : ℕ,
      (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1)) =
        (Finset.range m).prod (fun j => 1 - u ^ (j + 1)) *
          (Finset.range m).prod (fun j => 1 + u ^ (j + 1))) ∧
    (∑ m ∈ Finset.range (M + 1),
        a m * (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1)) =
      ∑ m ∈ Finset.range (M + 1),
        (a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) *
          (Finset.range m).prod (fun j => 1 + u ^ (j + 1))) ∧
    ((∑ m ∈ Finset.range (M + 1),
          a m * (Finset.range m).prod (fun j => 1 - (u ^ 2) ^ (j + 1))) *
        Ring.inverse
          (∑ m ∈ Finset.range (M + 1),
            a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) =
      (∑ m ∈ Finset.range (M + 1),
          (a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1))) *
            (Finset.range m).prod (fun j => 1 + u ^ (j + 1))) *
        Ring.inverse
          (∑ m ∈ Finset.range (M + 1),
            a m * (Finset.range m).prod (fun j => 1 - u ^ (j + 1)))) :=
  ⟨pochhammer_factor u,
   HabiroPochhammerBridge u,
   habiro_weighted_sum_factorization u a M,
   habiro_weighted_average_ratio_ring_inverse u a M⟩

end QOU.BraidKnot
