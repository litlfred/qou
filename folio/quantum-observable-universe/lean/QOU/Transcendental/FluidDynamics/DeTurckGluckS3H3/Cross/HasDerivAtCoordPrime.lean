import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates: `hasDerivAt_coord'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross`.

Archimedean step: T2 `hasDerivAt_coord'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma hasDerivAt_coord' {n : ℕ} {f : ℝ → EuclideanSpace ℝ (Fin n)} {f' : EuclideanSpace ℝ (Fin n)} {t : ℝ}
    (h : HasDerivAt f f' t) (i : Fin n) : HasDerivAt (fun s => f s i) (f' i) t :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t h

end QOU.FluidDynamics
