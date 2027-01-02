import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.CrossEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.HasDerivAtCoordPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.HasDerivAtCoords
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates: `hasDerivAt_cross`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross`.

Archimedean step: T2 `hasDerivAt_cross`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma hasDerivAt_cross {u v : ℝ → EuclideanSpace ℝ (Fin 3)} {u' v' : EuclideanSpace ℝ (Fin 3)} {t : ℝ} (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) : HasDerivAt (fun s => cross (u s) (v s)) (cross u' (v t) + cross (u t) v') t := by
  have a := hasDerivAt_coord' hu
  have b := hasDerivAt_coord' hv
  refine hasDerivAt_coords fun i => ?_
  fin_cases i <;> simp only [cross_eq]
  · exact (((a 1).mul (b 2)).sub ((a 2).mul (b 1))).congr_deriv (by simp; ring)
  · exact (((a 2).mul (b 0)).sub ((a 0).mul (b 2))).congr_deriv (by simp; ring)
  · exact (((a 0).mul (b 1)).sub ((a 1).mul (b 0))).congr_deriv (by simp; ring)

end QOU.FluidDynamics
