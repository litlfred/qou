import QOU.Transcendental.BringsSurface.CurveTriangulation.InvariantConj

/-!
# Shape and orientation are continuous on the curve

Archimedean step: T3 `IsModel.continuous_shape_orient`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Shape and orientation are continuous on the curve. -/
theorem IsModel.continuous_shape_orient (h : IsModel E) :
    (Continuous fun x => shape (E x)) ∧ Continuous fun x => orient (E x) := by
  have cP : Continuous (formP : (Fin 5 → ℂ) → ℂ) := by unfold formP e4; fun_prop
  have cQ : Continuous (formQ : (Fin 5 → ℂ) → ℂ) := by unfold formQ e5; fun_prop
  refine ⟨h.continuous_comp shape (fun _ v hc => (invariant_smul v hc).1) fun _ hv hB =>
    continuousAt_fold cP.continuousAt cQ.continuousAt (hB.forms_ne hv),
    h.continuous_comp orient (fun _ v hc => (invariant_smul v hc).2) fun v hv hB => ?_⟩
  have hP := cP.continuousAt (x := v)
  have hQ := cQ.continuousAt (x := v)
  refine ContinuousAt.div ?_ ?_ (pow_ne_zero 2 (perim_pos (hB.forms_ne hv)).ne')
  · exact Complex.continuous_im.continuousAt.comp (hP.mul (Complex.continuous_conj.continuousAt.comp hQ))
  · exact ((hP.norm.add hQ.norm).add (hP.sub hQ).norm).pow 2

end QOU.Brings.CurveChambers
