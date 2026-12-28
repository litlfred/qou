import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsFoldEq

/-!
# The shape is continuous

Archimedean step: T3 `continuousAt_fold`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- The fold is continuous away from the origin. -/
theorem continuousAt_fold {X : Type*} [TopologicalSpace X] {f g : X → ℂ} {x : X}
    (hf : ContinuousAt f x) (hg : ContinuousAt g x) (h : f x ≠ 0 ∨ g x ≠ 0) :
    ContinuousAt (fun y => fold (f y) (g y)) x := by
  have hp : ContinuousAt (fun y => perim (f y) (g y)) x := by unfold perim; fun_prop
  have h0 := (perim_pos h).ne'
  refine continuousAt_pi.2 fun i => ?_
  fin_cases i
  · exact ((hg.norm.add (hf.sub hg).norm).sub hf.norm).div hp h0
  · exact ((hf.norm.add (hf.sub hg).norm).sub hg.norm).div hp h0
  · exact ((hf.norm.add hg.norm).sub (hf.sub hg).norm).div hp h0

end QOU.Brings.TriangleFold
