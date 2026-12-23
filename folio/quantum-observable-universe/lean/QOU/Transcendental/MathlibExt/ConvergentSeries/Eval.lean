import QOU.Core.CutLimit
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

/-- The value is the point of the located cut of the partial sums, with the rate `(|κ|/r)^N · Σ |p_n| rⁿ`. -/
theorem ev_convergesTo {r : ℝ} (h0 : 0 < r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) (p : Conv r h0.le) (φ : ℂ →ₗ[ℝ] ℝ) (hφ : ∀ z, |φ z| ≤ ‖z‖) :
    (∀ N, |φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n) - φ (ev h0.le hκ p)| ≤ (∑' n, ‖coeff n p.1‖ * r ^ n) * (‖κ‖ / r) ^ N) ∧
      QOU.Core.CutLimit.ConvergesTo (fun N => φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n)) (φ (ev h0.le hκ p)) := by
  have hs := summable_ev p hκ
  have hle : ∀ N, |φ (∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n) - φ (ev h0.le hκ p)| ≤ ‖∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n - ev h0.le hκ p‖ :=
    fun N => by rw [← map_sub]; exact hφ _
  refine ⟨fun N => (hle N).trans ?_, QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_⟩
  · have h1 : ∑ n ∈ Finset.range N, coeff n p.1 * κ ^ n - ev h0.le hκ p = -∑' n, coeff (n + N) p.1 * κ ^ (n + N) := by
      rw [show ev h0.le hκ p = ∑' n, coeff n p.1 * κ ^ n from rfl, ← hs.of_norm.sum_add_tsum_nat_add N]; ring
    have h2 : ∀ n, ‖coeff (n + N) p.1 * κ ^ (n + N)‖ ≤ ‖coeff (n + N) p.1‖ * r ^ (n + N) * (‖κ‖ / r) ^ N := fun n => by
      rw [norm_mul, norm_pow, mul_assoc, pow_add ‖κ‖, pow_add r, mul_assoc, ← mul_pow, mul_div_cancel₀ _ h0.ne']
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hκ n) (by positivity)) (norm_nonneg _)
    have h3 : Summable fun n => ‖coeff (n + N) p.1‖ * r ^ (n + N) := (summable_nat_add_iff N).2 p.2
    rw [h1, norm_neg]
    refine (tsum_of_norm_bounded (h3.mul_right _).hasSum h2).trans ?_
    rw [tsum_mul_right]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [← p.2.sum_add_tsum_nat_add N]
    exact le_add_of_nonneg_left (Finset.sum_nonneg fun _ _ => by positivity)
  · obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hs.of_norm.hasSum.tendsto_sum_nat ε hε
    exact ⟨N, fun n hn => (hle n).trans_lt (by rw [← dist_eq_norm]; exact hN n hn)⟩

end ConvergentSeries
