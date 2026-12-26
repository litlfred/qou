import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# The ring of power series that converge absolutely on a disc

`Conv r` is the ring of the power series `Σ p_n hⁿ` with `Σ |p_n| rⁿ < ∞`.

Archimedean step: T3 `summable_mul` (the Cauchy product)
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem summable_mul {r : ℝ} (hr : 0 ≤ r) {p q : ℂ⟦X⟧} (hp : Summable fun n => ‖coeff n p‖ * r ^ n) (hq : Summable fun n => ‖coeff n q‖ * r ^ n) :
    Summable fun n => ‖coeff n (p * q)‖ * r ^ n := by
  have h1 := summable_sum_mul_antidiagonal_of_summable_mul (f := fun n => ‖coeff n p‖ * r ^ n) (g := fun n => ‖coeff n q‖ * r ^ n)
    (hp.mul_of_nonneg hq (fun n => by positivity) fun n => by positivity)
  refine h1.of_nonneg_of_le (fun n => by positivity) fun n => ?_
  rw [coeff_mul]
  refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans_eq ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [norm_mul, ← Finset.mem_antidiagonal.1 ha, pow_add]; ring

/-- The power series that converge absolutely for `|κ| ≤ r`. -/
def Conv (r : ℝ) (hr : 0 ≤ r) : Subalgebra ℂ ℂ⟦X⟧ where
  carrier := {p | Summable fun n => ‖coeff n p‖ * r ^ n}
  mul_mem' := summable_mul hr
  add_mem' {p q} hp hq := (hp.add hq).of_nonneg_of_le (fun n => by positivity) fun n => by
    rw [map_add, ← add_mul]; exact mul_le_mul_of_nonneg_right (norm_add_le _ _) (by positivity)
  algebraMap_mem' c := summable_of_ne_finset_zero (s := {0}) fun n hn => by
    rw [PowerSeries.algebraMap_apply, coeff_C, if_neg (by simpa using hn), norm_zero, zero_mul]

end ConvergentSeries
