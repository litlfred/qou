import QOU.Transcendental.BringsSurface.CurveTriangulation.PowFourFix

/-!
# The symmetries of the third corner

Archimedean step: T3 `IsModel.fix_two`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The symmetries of the third corner: at most one besides the identity, of order two. -/
theorem IsModel.fix_two (h : IsModel E) (S : Symmetries E) {x : X} (h0 : shape (E x) = corner ℝ 2) :
    ∃ τ : Perm (Fin 5), ∀ g, S.act g x = x → g = 1 ∨ g = τ := by
  obtain ⟨z1, z2, z3⟩ := forms_zero (h.isB x) (h.ne x)
  rw [h0] at z1 z2 z3
  obtain ⟨τ, hτ⟩ := (h.isB x).fix (h.ne x)
  refine ⟨τ, fun g hg => hτ g ?_⟩
  obtain ⟨l, hl, h1⟩ := (h.act_laws S).2.2.2 _ _ hg
  refine comp_eq_of_both (h.isB x) h1 (fun k => ?_) fun k => ?_
  · have := z1.1 (formP_eq_zero.2 k); simp [corner] at this
  · have := z2.1 (formQ_eq_zero.2 k); simp [corner] at this

end QOU.Brings.CurveChambers
