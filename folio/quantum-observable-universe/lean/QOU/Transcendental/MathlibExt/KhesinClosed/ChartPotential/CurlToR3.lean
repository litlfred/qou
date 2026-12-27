import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlPullCov
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.PullCovDot

/-!
# A potential of the field in a small chart: `curl_toR3`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 curl_toR3
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The curl in the two ways to write a vector. -/
lemma curl_toR3 {a : KhesinCorrected.E3 → KhesinCorrected.E3} {x : R3}
    (ha : DifferentiableAt ℝ a (toR3.symm x)) :
    curl (fun x => toR3 (a (toR3.symm x))) x = toR3 (curlE a (toR3.symm x)) := by
  have h : ∀ v, fderiv ℝ (fun x => toR3 (a (toR3.symm x))) x v =
      toR3 (fderiv ℝ a (toR3.symm x) (toR3.symm v)) := fun v => by
    have h := (toR3.toContinuousLinearMap.hasFDerivAt (x := a (toR3.symm x))).comp x
      (ha.hasFDerivAt.comp x toR3.symm.toContinuousLinearMap.hasFDerivAt)
    exact congrArg (fun T => T v) h.fderiv
  have hd : DifferentiableAt ℝ (fun x => toR3 (a (toR3.symm x))) x :=
    (toR3.differentiableAt).comp x (ha.comp x toR3.symm.differentiableAt)
  rw [curl_eq_classical hd]
  ext i
  fin_cases i <;> · simp only [curlE, pd, h]; rfl

end

end MathlibExt.KhesinClosed
