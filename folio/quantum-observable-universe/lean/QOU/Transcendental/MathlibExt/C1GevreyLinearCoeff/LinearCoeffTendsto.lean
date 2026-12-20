import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.TwoStepIncrementTendsto
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 8 of 11: `linear_coeff_tendsto`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 linear_coeff_tendsto
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **Main theorem (bean `qou-z8me`).** For `q > 1` and any positive solution of
`[m+k]_q b_{m+2} = b_{m+1} + b_m` (`k ≥ 1`),

    (−log_q b_m − m²/4) / m  →  (k − 1 − log_q(q − q⁻¹)) / 2.

For C1 (`k = 2`) the linear coefficient is `B = (1 − log_q(q − q⁻¹))/2`: a function
of `q`, not the integer `8`. -/
theorem linear_coeff_tendsto (hq : 1 < q) (hk : 1 ≤ k) (hb : ∀ m, 0 < b m)
    (hrec : IsC1Solution q k b) :
    Tendsto (fun m : ℕ => (-logb q (b m) - (m : ℝ) ^ 2 / 4) / m) atTop
      (𝓝 (linCoeff q k)) := by
  set B := linCoeff q k with hB
  set e : ℕ → ℝ := fun m => -logb q (b m) - (m : ℝ) ^ 2 / 4 - B * m with he
  have hinc := two_step_increment_tendsto hq hk hb hrec
  have hediff : Tendsto (fun m => e (m + 2) - e m) atTop (𝓝 0) := by
    have := hinc.add_const (logb q (q - q⁻¹))
    rw [neg_add_cancel] at this
    refine this.congr' ?_
    filter_upwards with m
    simp only [he, hB, linCoeff]
    push_cast
    ring
  have hediv := div_tendsto_zero_of_two_step_diff hediff
  have := hediv.const_add B
  rw [add_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with m hm
  have hm0 : (m : ℝ) ≠ 0 := by
    have : (0 : ℝ) < m := by exact_mod_cast hm
    exact this.ne'
  simp only [he]
  field_simp
  ring

end C1GevreyLinearCoeff
