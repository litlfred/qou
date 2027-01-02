import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SeqEqZero

/-!
# `GaroufalidisWheelerConnection`, step 24 of 111: `fe_unique`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 fe_unique
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {r : ℂ}

/-- functions on the disc with the same functional equation and value at `0` agree -/
theorem fe_unique (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {f g : ℂ → ℂ} {ξ : ℂ} (hξ : ‖ξ‖ < 1)
    (hf : ∀ ξ : ℂ, ‖ξ‖ < 1 →
      f ξ = (1 - r ^ 6 * ξ ^ 2) * f (r ^ 4 * ξ) - 2 * r ^ 2 * ξ * f (r ^ 2 * ξ))
    (hg : ∀ ξ : ℂ, ‖ξ‖ < 1 →
      g ξ = (1 - r ^ 6 * ξ ^ 2) * g (r ^ 4 * ξ) - 2 * r ^ 2 * ξ * g (r ^ 2 * ξ))
    (cf : ContinuousAt f 0) (cg : ContinuousAt g 0) (h0 : f 0 = g 0) : f ξ = g ξ := by
  have hρ := norm_nonneg r
  have hrn : ∀ n : ℕ, ‖r ^ n‖ ≤ 1 := fun n => by
    rw [norm_pow]; exact pow_le_one₀ hρ hr.le
  have hx : ∀ n : ℕ, ‖r ^ (2 * n) * ξ‖ < 1 := fun n => by
    rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) (hrn _)).trans_lt hξ
  have ht : Tendsto (fun n : ℕ => r ^ (2 * n) * ξ) atTop (𝓝 0) := by
    have : Tendsto (fun n : ℕ => (r ^ 2) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_norm_lt_one (by
        rw [norm_pow]; exact pow_lt_one₀ hρ hr (by norm_num))
    simpa [pow_mul] using this.mul_const ξ
  have hz := seq_eq_zero (w := fun n => f (r ^ (2 * n) * ξ) - g (r ^ (2 * n) * ξ))
    (α := fun n => -2 * r ^ 2 * (r ^ (2 * n) * ξ)) (β := fun n => 1 - r ^ 6 * (r ^ (2 * n) * ξ) ^ 2)
    (ε := fun n => 3 * (‖r‖ ^ 2) ^ n)
    ((summable_geometric_of_lt_one (by positivity) (pow_lt_one₀ hρ hr (by norm_num))).mul_left 3)
    (fun n => by
      have e4 : r ^ 4 * (r ^ (2 * n) * ξ) = r ^ (2 * (n + 2)) * ξ := by ring
      have e2 : r ^ 2 * (r ^ (2 * n) * ξ) = r ^ (2 * (n + 1)) * ξ := by ring
      have h1 := hf _ (hx n); have h2 := hg _ (hx n)
      rw [e4, e2] at h1 h2
      linear_combination h1 - h2)
    (fun n => by
      have a1 : ‖r ^ (2 * n) * ξ‖ ≤ (‖r‖ ^ 2) ^ n := by
        rw [norm_mul, norm_pow, pow_mul]
        exact mul_le_of_le_one_right (by positivity) hξ.le
      have a2 : ‖-2 * r ^ 2 * (r ^ (2 * n) * ξ)‖ ≤ 2 * (‖r‖ ^ 2) ^ n := by
        rw [norm_mul, norm_mul, norm_neg, Complex.norm_ofNat]
        have := hrn 2
        nlinarith [norm_nonneg (r ^ 2), norm_nonneg (r ^ (2 * n) * ξ)]
      have a3 : ‖r ^ 6 * (r ^ (2 * n) * ξ) ^ 2‖ ≤ (‖r‖ ^ 2) ^ n := by
        rw [norm_mul, norm_pow (r ^ (2 * n) * ξ)]
        have := hrn 6
        have b := (hx n).le
        have b0 := norm_nonneg (r ^ (2 * n) * ξ)
        have b1 : ‖r ^ (2 * n) * ξ‖ ^ 2 ≤ (‖r‖ ^ 2) ^ n := by nlinarith
        exact (mul_le_of_le_one_left (by positivity) this).trans b1
      have a4 := norm_sub_le (1 : ℂ) (r ^ 6 * (r ^ (2 * n) * ξ) ^ 2)
      rw [norm_one] at a4
      try dsimp only
      linarith)
    (by
      have := (cf.tendsto.comp ht).sub (cg.tendsto.comp ht)
      simpa [h0] using this)
    (fun n => by positivity) 0
  simpa [sub_eq_zero] using hz

end QOU.QCalculus.GaroufalidisWheelerConnection
