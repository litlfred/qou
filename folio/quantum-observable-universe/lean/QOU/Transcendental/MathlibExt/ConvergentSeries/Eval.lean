import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# The ring of power series that converge absolutely on a disc

`Conv r` is the ring of the power series `Σ p_n hⁿ` with `Σ |p_n| rⁿ < ∞`. `ev κ`, `|κ| ≤ r`, is the evaluation at `κ`, a ring homomorphism.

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

theorem summable_ev {r : ℝ} {hr : 0 ≤ r} (p : Conv r hr) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : Summable fun n => ‖coeff n p.1 * κ ^ n‖ :=
  p.2.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => by
    rw [norm_mul, norm_pow]; exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) hκ n) (norm_nonneg _)

/-- Evaluation at `κ`. -/
noncomputable def ev {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : Conv r hr →ₐ[ℂ] ℂ where
  toFun p := ∑' n, coeff n p.1 * κ ^ n
  map_one' := (tsum_eq_single 0 fun n hn => by
    change coeff n 1 * _ = 0; rw [coeff_one, if_neg hn, zero_mul]).trans (by change coeff 0 1 * _ = 1; rw [coeff_one, if_pos rfl, pow_zero, one_mul])
  map_mul' p q := by
    rw [tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm (summable_ev p hκ) (summable_ev q hκ)]
    refine tsum_congr fun n => ?_
    change coeff n (p.1 * q.1) * _ = _
    rw [coeff_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [← Finset.mem_antidiagonal.1 ha, pow_add]; ring
  map_zero' := (tsum_congr fun n => by change coeff n 0 * _ = 0; rw [map_zero, zero_mul]).trans tsum_zero
  map_add' p q := by
    rw [← (summable_ev p hκ).of_norm.tsum_add (summable_ev q hκ).of_norm]
    refine tsum_congr fun n => ?_
    change coeff n (p.1 + q.1) * _ = _
    rw [map_add, add_mul]
  commutes' c := (tsum_eq_single 0 fun n hn => by
    change coeff n (algebraMap ℂ ℂ⟦X⟧ c) * _ = 0
    rw [PowerSeries.algebraMap_apply, coeff_C, if_neg hn, zero_mul]).trans (by
      change coeff 0 (algebraMap ℂ ℂ⟦X⟧ c) * _ = _
      rw [PowerSeries.algebraMap_apply, coeff_C, if_pos rfl, pow_zero, mul_one])

theorem ev_eq {r : ℝ} {hr : 0 ≤ r} {κ : ℂ} (hκ : ‖κ‖ ≤ r) (p : Conv r hr) {a : ℂ} (h : HasSum (fun n => coeff n p.1 * κ ^ n) a) : ev hr hκ p = a :=
  h.tsum_eq

end ConvergentSeries
