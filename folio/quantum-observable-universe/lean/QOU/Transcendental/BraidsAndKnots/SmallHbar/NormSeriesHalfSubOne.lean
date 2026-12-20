import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormCoeffSuccLe
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 7 of 12: `norm_series_half_sub_one`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_series_half_sub_one
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **The gauge series at `t = 1/2`.** `‖H(1/2) − 1‖ ≤ β/(1 − β)`, `β = a/(1 − 2a)`, for
`a < 1/3`. -/
theorem norm_series_half_sub_one [NormOneClass R] (A B : R) (H : ℕ → R) (h0 : H 0 = 1)
    (hH : IsFormalGauge (kzM0 A B) H) {a : ℝ} (hA : ‖A‖ ≤ a) (hB : ‖B‖ ≤ a)
    (ha : 3 * a < 1) :
    ‖series H (1 / 2) - 1‖ ≤ a / (1 - 3 * a) := by
  have ha0 : 0 ≤ a := (norm_nonneg _).trans hA
  have h2 : 2 * a < 1 := by linarith
  have hd : 0 < 1 - 2 * a := by linarith
  set β := a / (1 - 2 * a) with hβdef
  have hβ0 : 0 ≤ β := div_nonneg ha0 hd.le
  have hβ1 : β < 1 := by rw [hβdef, div_lt_one hd]; linarith
  set r := (1 + β) / 2
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by simp only [r]; linarith
  have hb := boundedOn_kz_solution A B H h0 hH
  have hs := (summable_norm_of_bounded hb (t := 1 / 2) (by norm_num)).of_norm
  have hdom : ∀ k : ℕ, ‖(1 / 2 : ℝ) ^ (k + 1) • H (k + 1)‖ ≤ β / 2 * r ^ k := by
    intro k
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
    calc (1 / 2 : ℝ) ^ (k + 1) * ‖H (k + 1)‖ ≤ (1 / 2) ^ (k + 1) * (β * (1 + β) ^ k) := by
          gcongr; exact norm_coeff_succ_le A B H h0 hH hA hB h2 k
      _ = β / 2 * r ^ k := by simp only [r]; rw [div_pow, div_pow, pow_succ]; field_simp; ring
  have hgs : Summable fun k : ℕ => β / 2 * r ^ k :=
    (summable_geometric_of_lt_one hr0 hr1).mul_left _
  unfold series
  rw [hs.tsum_eq_zero_add, pow_zero, one_smul, h0, add_sub_cancel_left]
  calc ‖∑' k : ℕ, (1 / 2 : ℝ) ^ (k + 1) • H (k + 1)‖
      ≤ ∑' k : ℕ, β / 2 * r ^ k :=
        (norm_tsum_le_tsum_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hdom hgs)).trans
          (Summable.tsum_le_tsum hdom (Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hdom hgs)
            hgs)
    _ = β / 2 * (1 - r)⁻¹ := by rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
    _ = a / (1 - 3 * a) := by
        have h3 : 1 - 3 * a ≠ 0 := by linarith
        have hd' : 1 - 2 * a ≠ 0 := hd.ne'
        have hβu : β * (1 - 2 * a) = a := div_mul_cancel₀ a hd'
        have e : 1 - r = (1 - 3 * a) / (2 * (1 - 2 * a)) := by
          rw [eq_div_iff (mul_ne_zero two_ne_zero hd')]; simp only [r]
          linear_combination (-1 : ℝ) * hβu
        rw [e, inv_div, hβdef]
        field_simp
        rw [mul_comm a]
        exact mul_div_mul_left a _ (by intro h; apply hd'; linarith)
end Banach
end QOU.KZ.SmallHbar
