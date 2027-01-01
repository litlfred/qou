import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback
import QOU.Transcendental.MathlibExt.HelicityManifold.ChartIntegral
import Mathlib.Geometry.Manifold.Diffeomorph

/-!
# A diffeomorphism that preserves the volume form preserves the measure: `det_ee`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `det_ee`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

/-- The determinant of a linear map of `ℝ³`, by its values on the standard basis. -/
lemma det_ee (L : E3 →L[ℝ] E3) : L.det =
    L (ee 0) 0 * (L (ee 1) 1 * L (ee 2) 2 - L (ee 1) 2 * L (ee 2) 1) +
      L (ee 0) 1 * (L (ee 1) 2 * L (ee 2) 0 - L (ee 1) 0 * L (ee 2) 2) +
      L (ee 0) 2 * (L (ee 1) 0 * L (ee 2) 1 - L (ee 1) 1 * L (ee 2) 0) := by
  let e := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis
  have he : (e : Fin 3 → E3) = ![ee 0, ee 1, ee 2] := by
    funext i
    fin_cases i <;> simp [e, ee]
  have h1 := e.det_comp (L : E3 →ₗ[ℝ] E3) e
  rw [e.det_self, mul_one] at h1
  have h2 := e.det.map_three_comb (ee 0) (ee 1) (ee 2) (L (ee 0)) (L (ee 1)) (L (ee 2))
  have h3 : ∀ v : E3, v 0 • ee 0 + v 1 • ee 1 + v 2 • ee 2 = v := fun v => by
    have h := eq_sum_ee v
    rw [Fin.sum_univ_three] at h
    exact h.symm
  rw [h3, h3, h3, ← he, e.det_self, smul_eq_mul, mul_one] at h2
  refine h1.symm.trans (Eq.trans ?_ h2)
  congr 1
  funext i
  rw [Function.comp_apply, he]
  fin_cases i <;> rfl

end

end MathlibExt.HelicityManifold
