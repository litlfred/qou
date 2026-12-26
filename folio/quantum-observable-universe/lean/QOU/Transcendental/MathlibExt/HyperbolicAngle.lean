/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.HyperbolicDihedral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# The angles of hyperbolic cells

`MathlibExt.HyperbolicDihedral` computes the cosines of face and dihedral angles as ring elements.
Here is the one real step: the angle of two vectors of the same norm `N > 0` with `B u v = t N` is
`arccos t`. `faceAngle` and `dihedralAngle` are the angles at a vertex and along an edge.

Archimedean step: T3 ang_eq_arccos
-/

set_option autoImplicit false

namespace MathlibExt.HyperbolicDihedral

variable {M : Type*} [AddCommGroup M] [Module ℝ M] (B : LinearMap.BilinForm ℝ M)

/-- The angle between two vectors of positive norm. -/
noncomputable def ang (u v : M) : ℝ := Real.arccos (B u v / (√(B u u) * √(B v v)))

/-- The angle at `P` of the triangle `P X Y`. -/
noncomputable def faceAngle (P X Y : M) : ℝ := ang B (tang B P X) (tang B P Y)

/-- The angle along the line `P Q` between the half-planes through `X` and `Y`. -/
noncomputable def dihedralAngle (P Q X Y : M) : ℝ :=
  ang B (edgeNormal B P Q X) (edgeNormal B P Q Y)

variable {B}

/-- The angle of two vectors of the same norm `N > 0` with `B u v = t N` is `arccos t`. -/
theorem ang_eq_arccos {u v : M} {N t : ℝ} (h : SameNorm B u v N t) (hN : 0 < N) :
    ang B u v = Real.arccos t := by
  rw [ang, h.left, h.right, Real.mul_self_sqrt hN.le, h.prod, mul_div_assoc, div_self hN.ne',
    mul_one]

end MathlibExt.HyperbolicDihedral
