import QOU.Transcendental.BringsSurface.CurveTriangulation.FixTwo

/-!
# The third corner has symmetries of order two

Archimedean step: T3 `IsModel.sq_fix`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- A permutation that fixes the third corner has order dividing two. -/
theorem IsModel.sq_fix (h : IsModel E) (S : Symmetries E) {g : Perm (Fin 5)} {x : X} (h0 : shape (E x) = corner ℝ 2) (hg : S.act g x = x) :
    g * g = 1 := by
  obtain ⟨τ, hτ⟩ := h.fix_two S h0
  rcases hτ g hg with h1 | h1
  · rw [h1, one_mul]
  rcases hτ (g * g) (by rw [(h.act_laws S).2.1, hg, hg]) with h2 | h2
  · exact h2
  · have : g = 1 := by
      have h3 : g * g = g * 1 := by rw [h2, mul_one, h1]
      exact mul_left_cancel h3
    rw [this, one_mul]

end QOU.Brings.CurveChambers
