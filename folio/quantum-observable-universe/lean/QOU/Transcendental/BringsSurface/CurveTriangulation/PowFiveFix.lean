import QOU.Transcendental.BringsSurface.CurveTriangulation.EqOneOfScale

/-!
# The symmetries of the first corner

Archimedean step: T3 `IsModel.pow_five_fix`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The symmetries of the first corner have order dividing five. -/
theorem IsModel.pow_five_fix (h : IsModel E) (S : Symmetries E) {g : Perm (Fin 5)} {x : X} (h0 : shape (E x) = corner ℝ 0) (hg : S.act g x = x) :
    g ^ 5 = 1 := by
  obtain ⟨z1, z2, z3⟩ := forms_zero (h.isB x) (h.ne x)
  rw [h0] at z1 z2 z3
  obtain ⟨l, hl, h1⟩ := (h.act_laws S).2.2.2 _ _ hg
  have h5 : e5 (E x) ≠ 0 := fun k => by
    have := z2.1 (formQ_eq_zero.2 k); simp [corner] at this
  have hPQ : formP (E x) ≠ formQ (E x) := fun k => by have := z3.1 k; simp [corner] at this
  refine h.eq_one_of_scale hPQ ?_
  rw [comp_pow h1 5, pow_five h1 h5]

end QOU.Brings.CurveChambers
