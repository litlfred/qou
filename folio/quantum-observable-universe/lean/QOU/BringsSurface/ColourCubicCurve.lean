import MathlibExt.ColourCubicHomogeneous
import MathlibExt.CurveDifferential.Points
import Mathlib.Tactic.LinearCombination

/-!
# The colour cubic as a plane curve over the `z`-line

The colour cubic of `prop:color-elliptic`, over any commutative ring, as a polynomial in `X` with
coefficients in `R[z]`, and the first jet of `X` on its curve: away from the branch points
`X⁽¹⁾ = dX/dz` is `-(∂F/∂z)/(∂F/∂X)`.

## References
- [leitner2026] brings-surface/color-elliptic, brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Polynomial MathlibExt.CurveDifferential

namespace QOU.BringsSurface

universe u

variable (R : Type u) [CommRing R]

/-- The colour cubic `F = X³ + (z+1)X² + (z²+z+1)X + (z³+z²+z+1)`, as a polynomial in `X` over
`R[z]`. -/
-- Ref: [leitner2026] brings-surface/color-elliptic
noncomputable def colourCubicPoly : R[X][X] := ColourCubicHomogeneous.colourCubic X (C X)

/-- The value of the colour cubic at a point `(X, z) = (x, z)`. -/
-- Ref: [leitner2026] brings-surface/color-elliptic
theorem evalEval_colourCubicPoly (z x : R) :
    (colourCubicPoly R).evalEval z x = ColourCubicHomogeneous.colourCubic x z := by
  simp [colourCubicPoly, ColourCubicHomogeneous.colourCubic, evalEval]

/-- The colour cubic at an element of an `R[z]`-algebra. -/
theorem aeval_colourCubicPoly {A : Type*} [CommRing A] [Algebra R[X] A] (x : A) :
    aeval x (colourCubicPoly R) = x ^ 3 + (algebraMap R[X] A X + 1) * x ^ 2 +
      (algebraMap R[X] A X ^ 2 + algebraMap R[X] A X + 1) * x +
      (algebraMap R[X] A X ^ 3 + algebraMap R[X] A X ^ 2 + algebraMap R[X] A X + 1) := by
  simp [colourCubicPoly, ColourCubicHomogeneous.colourCubic]

/-- **The first jet of `X` on the colour curve.**
`(3X² + 2(z+1)X + z²+z+1) X⁽¹⁾ = -(X² + (2z+1)X + 3z²+2z+1)`. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem colourCubicPoly_first_jet
    (δ : Derivation R (PlaneCurve (colourCubicPoly R)) (PlaneCurve (colourCubicPoly R)))
    (hδ : δ (PlaneCurve.z _) = 1) :
    letI x := PlaneCurve.x (colourCubicPoly R)
    letI z := PlaneCurve.z (colourCubicPoly R)
    (3 * x ^ 2 + 2 * (z + 1) * x + (z ^ 2 + z + 1)) * δ x =
      -(x ^ 2 + (2 * z + 1) * x + (3 * z ^ 2 + 2 * z + 1)) := by
  set x := PlaneCurve.x (colourCubicPoly R)
  set z := PlaneCurve.z (colourCubicPoly R)
  have hF : x ^ 3 + (z + 1) * x ^ 2 + (z ^ 2 + z + 1) * x + (z ^ 3 + z ^ 2 + z + 1) = 0 := by
    have h := PlaneCurve.aeval_x_self (colourCubicPoly R)
    exact (aeval_colourCubicPoly R x).symm.trans h
  have h := congrArg δ hF
  simp only [map_add, δ.leibniz, δ.leibniz_pow, map_zero, δ.map_one_eq_zero, smul_eq_mul,
    nsmul_eq_mul, show δ z = 1 from hδ] at h
  push_cast at h
  linear_combination h

end QOU.BringsSurface
