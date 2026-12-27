import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.CurlToR3

/-!
# A potential of the field in a small chart: `det3_mulVec`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 det3_mulVec
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff Matrix
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

lemma det3_mulVec (J : Matrix (Fin 3) (Fin 3) ℝ) : det3 (J *ᵥ Pi.single 0 1) (J *ᵥ Pi.single 1 1)
    (J *ᵥ Pi.single 2 1) = J.det := by
  rw [det3_expand, Matrix.det_fin_three]
  simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  ring

end

end MathlibExt.KhesinClosed
