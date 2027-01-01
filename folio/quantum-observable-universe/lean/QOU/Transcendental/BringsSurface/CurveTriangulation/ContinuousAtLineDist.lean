import QOU.Transcendental.BringsSurface.CurveTriangulation.EqSmulOfLineDist

/-!
# The distance of two lines is continuous

Archimedean step: T3 `continuousAt_lineDist`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The distance of two moving lines is continuous. -/
theorem continuousAt_lineDist {Y : Type*} [TopologicalSpace Y] {f g : Y → Fin 5 → ℂ} {y : Y}
    (hf : ContinuousAt f y) (hg : ContinuousAt g y) (h1 : f y ≠ 0) (h2 : g y ≠ 0) :
    ContinuousAt (fun z => lineDist (f z) (g z)) y := by
  refine ContinuousAt.div ?_ (hf.norm.mul hg.norm) (mul_ne_zero (norm_ne_zero_iff.2 h1) (norm_ne_zero_iff.2 h2))
  refine (continuousAt_pi.2 fun p => ?_).norm
  have a := fun i => continuousAt_pi.1 hf i
  have b := fun i => continuousAt_pi.1 hg i
  exact ((a p.1).mul (b p.2)).sub ((a p.2).mul (b p.1))

end QOU.Brings.CurveChambers
