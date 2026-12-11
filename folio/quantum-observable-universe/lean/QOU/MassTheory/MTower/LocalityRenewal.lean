import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# Exact locality: the remainder is the same law, shifted

Pure algebra over a commutative ring; no measured value, no `ε`. Owner, 2026-12-07: "Can you make
the bound exact with the categorical setup? Not just an epsilon Delta bound."

`FilteredLocality.tail_bound` and `local_computability` bound the remainder after radius `N`.
This file gives the remainder exactly.

* `observation_renewal`: for the observation law with weights `(1 − ρ) ρʳ`,
  `S_{N+j}(c) = S_N(c) + ρᴺ · S_j(c(N + ·))`. The part beyond radius `N` is **exactly** `ρᴺ` times
  the same law applied to the observable translated by `N` raising steps. So the remainder is
  not just small: it is the same computation again, scaled by the weight `ρᴺ = q^{−N}` of the
  pure raising word `Xᴺ`.
* `slot_renewal`: for the slot `f_M(x) = h Σ_{m<M} F(x · qi^{2m+1})` (any `F`),
  `f_{N+j}(x) = f_N(x) + f_j(qi^{2N} · x)`. The depth beyond `N` is **exactly** the same slot at
  the argument rescaled by `q^{−2N}`, the `q`-shift of `Li₂^q`. Taking `j = 1` gives the
  `q`-difference equation `f_{N+1}(x) − f_N(x) = h F(x q^{−(2N+1)})`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.LocalityRenewal

open Finset

variable {R : Type*} [CommRing R]

/-- The observation law with weights `(1 − ρ) ρʳ`, to radius `N`. -/
def obs (ρ : R) (c : ℕ → R) (N : ℕ) : R := ∑ r ∈ range N, (1 - ρ) * ρ ^ r * c r

/-- **Exact renewal.** -/
theorem observation_renewal (ρ : R) (c : ℕ → R) (N j : ℕ) :
    obs ρ c (N + j) = obs ρ c N + ρ ^ N * obs ρ (fun r => c (N + r)) j := by
  unfold obs
  rw [sum_range_add, mul_sum]
  congr 1
  refine sum_congr rfl fun r _ => ?_
  rw [pow_add]
  ring

/-- The slot to depth `M`, for any summand `F`. -/
def slot (h qi : R) (F : R → R) (x : R) (M : ℕ) : R :=
  h * ∑ m ∈ range M, F (x * qi ^ (2 * m + 1))

/-- **Exact `q`-shift.** -/
theorem slot_renewal (h qi : R) (F : R → R) (x : R) (N j : ℕ) :
    slot h qi F x (N + j) = slot h qi F x N + slot h qi F (qi ^ (2 * N) * x) j := by
  unfold slot
  rw [sum_range_add, mul_add]
  congr 2
  refine sum_congr rfl fun m _ => ?_
  congr 1
  rw [show 2 * (N + m) + 1 = 2 * N + (2 * m + 1) by ring, pow_add]
  ring

end QOU.MassTheory.MTower.LocalityRenewal
