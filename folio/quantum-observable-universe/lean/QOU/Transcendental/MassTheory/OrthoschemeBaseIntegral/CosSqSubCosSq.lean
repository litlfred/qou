import QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral.IntegralLogSinEq

/-!
# `OrthoschemeBaseIntegral`, step 7 of 12: `cos_sq_sub_cos_sq`

Split from `QOU.Transcendental.MassTheory.OrthoschemeBaseIntegral` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeBaseIntegral.lean`.

Archimedean step: T1 cos_sq_sub_cos_sq
-/

namespace QOU.Archimedean.HyperbolicVolume

open Real MeasureTheory intervalIntegral Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- `cos²φ − cos²ψ = sin(ψ+φ)·sin(ψ−φ)`. -/
theorem cos_sq_sub_cos_sq (ψ φ : ℝ) :
    Real.cos φ ^ 2 - Real.cos ψ ^ 2 = Real.sin (ψ + φ) * Real.sin (ψ - φ) := by
  have hψ := Real.sin_sq_add_cos_sq ψ
  have hφ := Real.sin_sq_add_cos_sq φ
  rw [Real.sin_add, Real.sin_sub]
  linear_combination (-(Real.cos φ ^ 2)) * hψ + (Real.cos ψ ^ 2) * hφ

/-! ### 3. The orthoscheme value

Milnor's Appendix reports the value `Λ(a)/2` for the orthoscheme; this is that
computation, in the reduced one-dimensional form. -/

end QOU.Archimedean.HyperbolicVolume
