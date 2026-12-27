import QOU.Transcendental.MathlibExt.StraightClass
import QOU.Transcendental.MathlibExt.StraightVolumeForm
import MathlibExt.PlaneConfiguration

/-!
# The volume integral when the vertices go to the boundary, step 1 of 21: `matEntry_mkP`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_mkP`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The operator with given entries. -/
noncomputable def mkP (M : Fin 2 → Fin 2 → ℂ) : Plane :=
  LinearMap.toContinuousLinearMap (𝕜 := ℂ) (E := EuclideanSpace ℂ (Fin 2)) (F' := EuclideanSpace ℂ (Fin 2))
    { toFun := fun x => WithLp.toLp 2 fun i => M i 0 * x 0 + M i 1 * x 1
      map_add' := fun x y => PiLp.ext fun i => by
        change M i 0 * (x 0 + y 0) + M i 1 * (x 1 + y 1) = (M i 0 * x 0 + M i 1 * x 1) + (M i 0 * y 0 + M i 1 * y 1)
        ring
      map_smul' := fun c x => PiLp.ext fun i => by
        change M i 0 * (c * x 0) + M i 1 * (c * x 1) = c * (M i 0 * x 0 + M i 1 * x 1)
        ring }

/-- The entries of the operator with given entries. -/
theorem matEntry_mkP (M : Fin 2 → Fin 2 → ℂ) (i j : Fin 2) : matEntry (mkP M) i j = M i j := by
  change M i 0 * (EuclideanSpace.single j (1 : ℂ) : EuclideanSpace ℂ (Fin 2)) 0 +
    M i 1 * (EuclideanSpace.single j (1 : ℂ) : EuclideanSpace ℂ (Fin 2)) 1 = M i j
  rw [EuclideanSpace.single_apply, EuclideanSpace.single_apply]
  fin_cases j <;> simp

end MathlibExt.GeneralLinear
