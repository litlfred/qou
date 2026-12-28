import QOU.Transcendental.BringsSurface.CurveTriangulation.CurvePointNb

/-!
# Shape and orientation in a chamber

Archimedean step: T3 `IsModel.shape_curvePoint`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The point with weights `t` in the chamber `i` has shape `t`, and the orientation of the chamber. -/
theorem IsModel.shape_curvePoint (h : IsModel E) (S : Symmetries E) {s : (Fin 3 → ℝ) → X}
    (hsT : ∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t)))
    {t : Fin 3 → ℝ} (ht : t ∈ Tri) (i : Fin 240) : shape (E (S.curvePoint s i t)) = t ∧
      0 ≤ (if sg i then -1 else 1) * orient (E (S.curvePoint s i t)) := by
  constructor
  · have h1 : shape (E (S.curvePoint s i t)) = shape (E (if sg i then S.kappa (s t) else s t)) := (h.invariant_act S _ _).1
    rw [h1]
    split_ifs
    · rw [(S.invariant_kappa _).1]; exact (hsT t ht).1
    · exact (hsT t ht).1
  · have h1 : orient (E (S.curvePoint s i t)) = orient (E (if sg i then S.kappa (s t) else s t)) := (h.invariant_act S _ _).2
    rw [h1]
    split_ifs
    · rw [(S.invariant_kappa _).2]; have := (hsT t ht).2; linarith
    · have := (hsT t ht).2; linarith

end QOU.Brings.CurveChambers
