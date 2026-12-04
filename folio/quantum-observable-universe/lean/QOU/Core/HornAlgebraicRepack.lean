/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import QOU.Core.QPochhammerHornSplit

/-!
# The horn, repacked algebraically: area `(q − q⁻¹)ᵏ`, volume `[k]!`

The "Gabriel's horn" split of the 4₁ tower term writes `2 sin x = 2x · sinc x`: a weight-one
area `k!(2π/N)ᵏ` that carries `π`, and a bulk `∏ sinc(jπ/N)` that is a power series in `h = π/N`
with rational coefficients. Both pieces are transcendental although their product
`∏ 2 sin(jπ/N)` is algebraic. This file repacks the split so that **both pieces stay in the base
ring at every level**, over any commutative ring with a unit `q` (no `ℝ`, no `π`):

    ∏_{j=1}^{k} (q^j − q^{−j})  =  (q − q⁻¹)ᵏ · ∏_{j=1}^{k} ⟨j⟩,     ⟨j⟩ = S_{j−1}(q + q⁻¹)

(`prod_sub_inv_pow_eq`), where `S` is Mathlib's Vieta–Fibonacci (rescaled Chebyshev `U`)
polynomial with integer coefficients, so `⟨j⟩` is the symmetric quantum integer, a polynomial in
`δ = q + q⁻¹` over `ℤ`.

* **area** `(q − q⁻¹)ᵏ`, and after the classical normalisation `(q − q⁻¹)ᵏ · k!`;
* **volume** `∏ ⟨j⟩` (resp. `∏ ⟨j⟩ / j`), equal to `k!` (resp. `1`) at the classical point
  `δ = 2` (`volume_at_classical`: `S_{j−1}(2) = j`).

Two readings of the same identity:

* root of unity `q = e^{iπ/N}`: `q^j − q^{−j} = 2i sin(jπ/N)`, `δ = 2cos(π/N)`; the volume is
  `∏ sin(jπ/N)/sin(π/N)`, an algebraic integer (`QOU/Transcendental/MassTheory/HornRepackReal.lean`);
* real `q = e^s` (the mass-tower slot): `q^j − q^{−j} = 2 sinh(js)`, `δ = 2cosh s`, and
  `q − q⁻¹` is the slot's `h`. Then the slot coefficient is
  `e_n = p^{n(n−1)/2} / (hⁿ ⟨n⟩!)`, `p = q⁻¹` (`slotCoeff_eq_area_volume`): area `hⁿ`, volume
  the quantum factorial.

So `π` (resp. `log q`) enters only through the area's normalisation `q − q⁻¹ ↔ 2πi/N`; the volume
is packed by integer polynomials in `δ`, one per level.

-- Ref: [leitner2026] QOU/Transcendental/BraidKnotOctonion/KashaevEndpointSplit.lean
-- Ref: [leitner2026] QOU/Core/QPochhammerHornSplit.lean
-/

set_option autoImplicit false

namespace QOU.Core.HornAlgebraicRepack

open Finset Polynomial Polynomial.Chebyshev

variable {R : Type*} [CommRing R]

/-- **The quantum-integer recursion.** If `q · q' = 1`, then
`S_n(q + q') · (q − q') = q^{n+1} − q'^{n+1}`. -/
theorem S_eval_mul_sub (q q' : R) (hq : q * q' = 1) :
    ∀ n : ℕ, (S R (n : ℤ)).eval (q + q') * (q - q') = q ^ (n + 1) - q' ^ (n + 1)
  | 0 => by simp
  | 1 => by simp; ring
  | n + 2 => by
    have h2 := S_add_two R (n : ℤ)
    have e : ((n + 2 : ℕ) : ℤ) = (n : ℤ) + 2 := by push_cast; ring
    have e1 : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by push_cast; ring
    rw [e, h2, eval_sub, eval_mul, eval_X]
    have ih1 := S_eval_mul_sub q q' hq (n + 1)
    have ih0 := S_eval_mul_sub q q' hq n
    rw [e1] at ih1
    linear_combination (q + q') * ih1 - ih0 + (q ^ (n + 1) - q' ^ (n + 1)) * hq

/-- The symmetric quantum integer `⟨j⟩ = S_{j−1}(q + q')`, written with `j = i + 1`. -/
noncomputable def qsym (q q' : R) (i : ℕ) : R := (S R (i : ℤ)).eval (q + q')

/-- **Horn, algebraic form.** `∏_{j=1}^{k} (q^j − q'^j) = (q − q')ᵏ · ∏_{j=1}^{k} ⟨j⟩`. -/
theorem prod_sub_inv_pow_eq (q q' : R) (hq : q * q' = 1) (k : ℕ) :
    ∏ i ∈ range k, (q ^ (i + 1) - q' ^ (i + 1)) = (q - q') ^ k * ∏ i ∈ range k, qsym q q' i := by
  have hc : (q - q') ^ k = ∏ _i ∈ range k, (q - q') := by simp
  rw [hc, ← prod_mul_distrib]
  refine prod_congr rfl fun i _ => ?_
  rw [qsym, mul_comm, S_eval_mul_sub q q' hq i]

/-- **Classical point.** At `δ = 2` every quantum integer is the integer: `⟨j⟩ = j`, so the volume
`∏ ⟨j⟩` is `k!`. -/
theorem volume_at_classical (k : ℕ) :
    ∏ i ∈ range k, (S R (i : ℤ)).eval 2 = (k.factorial : R) := by
  rw [← prod_range_add_one_eq_factorial, Nat.cast_prod]
  refine prod_congr rfl fun i _ => ?_
  rw [S_eval_two]
  push_cast
  ring

/-- **Area × volume in a `ℚ`-algebra.** `∏ (q^j − q'^j) = ((q − q')ᵏ k!) · ∏ (⟨j⟩ / j)`;
the volume factor is `1` at `δ = 2`. -/
theorem prod_sub_inv_pow_eq_area_mul_volume {K : Type*} [Field K] [CharZero K]
    (q q' : K) (hq : q * q' = 1) (k : ℕ) :
    ∏ i ∈ range k, (q ^ (i + 1) - q' ^ (i + 1)) =
      ((q - q') ^ k * (k.factorial : K)) * ∏ i ∈ range k, (qsym q q' i / ((i + 1 : ℕ) : K)) := by
  rw [prod_sub_inv_pow_eq q q' hq, prod_div_distrib, ← Nat.cast_prod,
    prod_range_add_one_eq_factorial]
  have : (k.factorial : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  field_simp

/-- `1 − q'^{2j} = q'^j (q^j − q'^j)` when `q q' = 1`. -/
theorem one_sub_sq_pow (q q' : R) (hq : q * q' = 1) (j : ℕ) :
    1 - (q' ^ 2) ^ j = q' ^ j * (q ^ j - q' ^ j) := by
  have : (q * q') ^ j = 1 := by rw [hq, one_pow]
  rw [mul_pow] at this
  linear_combination (-1 : R) * this

/-- **The slot's `q`-Pochhammer, repacked.** With `p = q'`:
`(p²; p²)_k = p^{Σ j} · (q − p)ᵏ · ∏ ⟨j⟩`. The area `(q − q⁻¹)ᵏ = hᵏ` is the slot's `h`. -/
theorem qPochSelf_sq_eq (q q' : R) (hq : q * q' = 1) (k : ℕ) :
    QOU.Core.QPochhammerHornSplit.qPochSelf (q' ^ 2) k =
      q' ^ (∑ i ∈ range k, (i + 1)) * ((q - q') ^ k * ∏ i ∈ range k, qsym q q' i) := by
  unfold QOU.Core.QPochhammerHornSplit.qPochSelf
  rw [← prod_sub_inv_pow_eq q q' hq, ← prod_pow_eq_pow_sum, ← prod_mul_distrib]
  exact prod_congr rfl fun i _ => one_sub_sq_pow q q' hq (i + 1)

/-- **Slot coefficient = area × volume.** In a field, with `p = q⁻¹`, `h = q − p`:
`e_n = p^{n²} / (p²;p²)_n = p^{n² − Σ_{j≤n} j} / (hⁿ ∏_{j≤n} ⟨j⟩)`. -/
theorem slotCoeff_eq_area_volume {K : Type*} [Field K] (q p : K) (hq : q * p = 1) (n : ℕ) :
    QOU.Core.QPochhammerHornSplit.slotCoeff p n =
      p ^ (n ^ 2) / (p ^ (∑ i ∈ range n, (i + 1)) * ((q - p) ^ n * ∏ i ∈ range n, qsym q p i)) := by
  unfold QOU.Core.QPochhammerHornSplit.slotCoeff
  rw [qPochSelf_sq_eq q p hq]

end QOU.Core.HornAlgebraicRepack
