import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousOf

/-!
# Shape and orientation of a point of the curve

Archimedean step: T3 `invariant_smul`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The shape of the triangle `0, P, Q` at a point of `ℂ⁵`. -/
noncomputable def shape (v : Fin 5 → ℂ) : Fin 3 → ℝ := fold (formP v) (formQ v)

/-- The signed area of the triangle, normalised by its perimeter. -/
noncomputable def orient (v : Fin 5 → ℂ) : ℝ := area (formP v) (formQ v) / perim (formP v) (formQ v) ^ 2

/-- Shape and orientation depend only on the point of projective space. -/
theorem invariant_smul {c : ℂ} (v : Fin 5 → ℂ) (hc : c ≠ 0) : shape (c • v) = shape v ∧ orient (c • v) = orient v := by
  have := norm_ne_zero_iff.2 (pow_ne_zero 20 hc)
  constructor
  · rw [shape, formP_smul, formQ_smul, fold_smul (pow_ne_zero _ hc), shape]
  · rw [orient, formP_smul, formQ_smul, (perim_area_smul _ _ _).2, (perim_area_smul _ _ _).1, mul_pow,
      mul_div_mul_left _ _ (pow_ne_zero 2 this), orient]

end QOU.Brings.CurveChambers
