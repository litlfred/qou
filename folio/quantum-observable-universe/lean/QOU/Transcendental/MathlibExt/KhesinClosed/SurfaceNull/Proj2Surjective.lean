import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Geometry.Manifold.MFDeriv.Atlas

/-!
# The image of a surface in a 3-manifold is a null set: `proj2_surjective`

One step towards `measure_image_eq_zero`; see `SurfaceNull.lean`.

Archimedean step: T2 proj2_surjective
-/

set_option autoImplicit false
open MeasureTheory Set
open scoped Manifold

namespace MathlibExt.KhesinClosed

abbrev E3 := EuclideanSpace ℝ (Fin 3)

abbrev E2 := EuclideanSpace ℝ (Fin 2)

/-- The first two coordinates. -/
noncomputable def proj2 : E3 →L[ℝ] E2 :=
  LinearMap.toContinuousLinearMap
    { toFun := fun x => !₂[x 0, x 1]
      map_add' := fun x y => by ext i; fin_cases i <;> simp
      map_smul' := fun c x => by ext i; fin_cases i <;> simp }

lemma proj2_surjective : Function.Surjective proj2 := fun y => by
  refine ⟨!₂[y 0, y 1, 0], ?_⟩
  ext i
  fin_cases i <;> simp [proj2]

end MathlibExt.KhesinClosed
