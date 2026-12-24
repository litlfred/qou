import QOU.Transcendental.MathlibExt.FundamentalSet.MeasureLeOfDisjointImages

/-!
# Sets that meet every orbit: `volume_strip`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.FundamentalSet`.

Archimedean step: T3 `volume_strip`
-/

set_option autoImplicit false

open MeasureTheory Set

namespace MathlibExt.FundamentalSet

/-- A strip in the plane has infinite area. -/
theorem volume_strip {b : ℂ} (hb : b ≠ 0) : volume {z : ℂ | (z / b).re ∈ Ico (0 : ℝ) 1} = ⊤ := by
  have h1 : volume {z : ℂ | z.re ∈ Ico (0 : ℝ) 1} = ⊤ := by
    have h2 := Complex.volume_preserving_equiv_real_prod.measure_preimage
      (s := Ico (0 : ℝ) 1 ×ˢ (univ : Set ℝ)) (measurableSet_Ico.prod MeasurableSet.univ).nullMeasurableSet
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ico, Real.volume_univ, sub_zero, ENNReal.ofReal_one,
      one_mul] at h2
    rw [← h2]
    congr 1
    ext z
    simp [Complex.measurableEquivRealProd]
  let L : ℂ →ₗ[ℝ] ℂ := (LinearMap.mulRight ℂ b⁻¹).restrictScalars ℝ
  have hL : LinearMap.det L ≠ 0 := by
    let e : ℂ ≃ₗ[ℝ] ℂ := (LinearEquiv.smulOfNeZero ℂ ℂ b⁻¹ (inv_ne_zero hb)).restrictScalars ℝ
    have h3 : L = (e : ℂ →ₗ[ℝ] ℂ) := by
      refine LinearMap.ext fun z => ?_
      change z * b⁻¹ = b⁻¹ • z
      rw [smul_eq_mul, mul_comm]
    rw [h3]
    exact (LinearEquiv.isUnit_det' e).ne_zero
  have h4 := Measure.addHaar_preimage_linearMap volume hL {z : ℂ | z.re ∈ Ico (0 : ℝ) 1}
  rw [h1, ENNReal.mul_top (by simpa using hL)] at h4
  exact h4

end MathlibExt.FundamentalSet
