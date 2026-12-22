import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.C1LinearCoeff
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 10 of 11: `quad_coeff_tendsto`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 quad_coeff_tendsto
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **The quadratic coefficient is `1/4`** (q-Gevrey order `½` in the corpus's
`2·log_q|b_m|/m² → −½` normalisation), as a corollary. -/
theorem quad_coeff_tendsto (hq : 1 < q) (hk : 1 ≤ k) (hb : ∀ m, 0 < b m)
    (hrec : IsC1Solution q k b) :
    Tendsto (fun m : ℕ => -logb q (b m) / (m : ℝ) ^ 2) atTop (𝓝 (1 / 4)) := by
  have hl := linear_coeff_tendsto hq hk hb hrec
  have hinv : Tendsto (fun m : ℕ => (m : ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have := (hl.mul hinv).const_add (1 / 4)
  rw [mul_zero, add_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with m hm
  have hm0 : (m : ℝ) ≠ 0 := by
    have : (0 : ℝ) < m := by exact_mod_cast hm
    exact this.ne'
  field_simp
  ring

end C1GevreyLinearCoeff
