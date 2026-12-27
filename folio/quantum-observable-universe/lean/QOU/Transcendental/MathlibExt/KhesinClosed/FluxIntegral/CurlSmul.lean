import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral.ExistsBounds

/-!
# The flux of the field through a small loop: `curl_smul`

One step towards `integral_fluxDens`; see `FluxIntegral.lean`.

Archimedean step: T2 curl_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The curl of a field times a function. -/
lemma curl_smul {χ : R3 → ℝ} {a : R3 → R3} {y : R3} (hχ : DifferentiableAt ℝ χ y)
    (ha : DifferentiableAt ℝ a y) : curl (fun z => χ z • a z) y = χ y • curl a y +
      ![fderiv ℝ χ y (e 1) * a y 2 - fderiv ℝ χ y (e 2) * a y 1,
        fderiv ℝ χ y (e 2) * a y 0 - fderiv ℝ χ y (e 0) * a y 2,
        fderiv ℝ χ y (e 0) * a y 1 - fderiv ℝ χ y (e 1) * a y 0] := by
  have h1 : ∀ v, fderiv ℝ (fun z => χ z • a z) y v = χ y • fderiv ℝ a y v + fderiv ℝ χ y v • a y :=
    fun v => by
      rw [show fderiv ℝ (fun z => χ z • a z) y = _ from fderiv_smul hχ ha]; rfl
  have h2 : DifferentiableAt ℝ (fun z => χ z • a z) y := hχ.smul ha
  rw [curl_eq_classical h2, curl_eq_classical ha]
  ext i
  fin_cases i <;> simp [h1] <;> ring

end

end MathlibExt.KhesinClosed
