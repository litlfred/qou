import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoQSeqOne

/-!
# `DilogPartBWP1Refutation`, step 10 of 24: `tendsto_wpRefBeta_zero`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_wpRefBeta_zero
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `β_m → 0`. -/
theorem tendsto_wpRefBeta_zero (hx0 : 0 < x) : Tendsto (wpRefBeta x) atTop (𝓝 0) := by
  unfold wpRefBeta
  have hexp : Tendsto (fun m : ℕ => Real.exp (-(m : ℝ))) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp
      (tendsto_neg_atBot_iff.mpr (tendsto_natCast_atTop_atTop (R := ℝ)))
  have hnum : Tendsto (fun m : ℕ => wpRefL x * Real.exp (-(m : ℝ))) atTop (𝓝 0) := by
    simpa using hexp.const_mul (wpRefL x)
  have hden : Tendsto (fun m : ℕ => ((m : ℝ) + Real.exp (-(m : ℝ)))⁻¹) atTop (𝓝 0) :=
    Tendsto.inv_tendsto_atTop wpRef_denom_atTop
  have : Tendsto (fun m : ℕ => (wpRefL x * Real.exp (-(m : ℝ)))
      * ((m : ℝ) + Real.exp (-(m : ℝ)))⁻¹) atTop (𝓝 (0 * 0)) := hnum.mul hden
  rw [mul_zero] at this
  simpa [div_eq_mul_inv] using this

end QOU.Archimedean
