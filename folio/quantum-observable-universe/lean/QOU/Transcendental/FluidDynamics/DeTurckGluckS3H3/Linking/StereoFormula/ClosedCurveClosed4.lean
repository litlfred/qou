import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `closed4`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `closed4`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- A closed curve in `S³` as a curve in `ℝ⁴`. -/
lemma ClosedCurve.closed4 {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) : Closed4 a fun s => (γ s).v :=
  ⟨h.nonneg, h.cont, by rw [h.closed], h.ex⟩

end QOU.FluidDynamics.S3
