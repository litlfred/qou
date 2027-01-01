import QOU.Transcendental.BringsSurface.CurveTriangulation.CurvePointEqIff

/-!
# The chambers cover the curve

Archimedean step: T3 `IsModel.exists_curvePoint`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable
open CentralExtension.Cech.Bring

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The chambers cover the curve. -/
theorem IsModel.exists_curvePoint (h : IsModel E) (S : Symmetries E) {s : (Fin 3 → ℝ) → X}
    (hsT : ∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t))) (x : X) : ∃ i, ∃ t ∈ Tri, S.curvePoint s i t = x := by
  have mem : ∀ x, shape (E x) ∈ Tri := fun x => fold_mem ((h.isB x).forms_ne (h.ne x))
  have key : ∀ x, 0 ≤ orient (E x) → ∀ b : Bool, ∃ g, S.act g (if b then S.kappa (s (shape (E x))) else s (shape (E x))) =
      if b then S.kappa x else x := by
    intro x hx b
    obtain ⟨g, hg⟩ := h.exists_act_eq S (x := x) (y := s (shape (E x))) (hsT _ (mem x)).1.symm hx
      (hsT _ (mem x)).2
    refine ⟨g, ?_⟩
    cases b
    · exact hg
    · simp only [if_true]; rw [← (h.kappa_laws S).2]; exact congrArg S.kappa hg
  rcases le_total 0 (orient (E x)) with hx | hx
  · obtain ⟨g, hg⟩ := key x hx false
    obtain ⟨i, hi, hi'⟩ := label_surjective g false
    exact ⟨i, shape (E x), mem x, by rw [Symmetries.curvePoint, hi, hi']; exact hg⟩
  · have hy : 0 ≤ orient (E (S.kappa x)) := by rw [(S.invariant_kappa _).2]; linarith
    obtain ⟨g, hg⟩ := key _ hy true
    obtain ⟨i, hi, hi'⟩ := label_surjective g true
    refine ⟨i, shape (E (S.kappa x)), mem _, ?_⟩
    rw [Symmetries.curvePoint, hi, hi']; refine hg.trans ?_
    simp only [if_true]; exact (h.kappa_laws S).1 x

end QOU.Brings.CurveChambers
