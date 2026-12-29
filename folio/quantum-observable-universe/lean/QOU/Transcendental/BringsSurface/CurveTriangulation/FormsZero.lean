import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsShape

/-!
# The forms at the three corners

Archimedean step: T3 `forms_zero`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The closed triangle. -/
abbrev Tri : Set (Fin 3 → ℝ) := stdSimplex ℝ (Fin 3)

/-- The first form vanishes at the first corner, the second at the second, and they agree at the third. -/
theorem forms_zero {v : Fin 5 → ℂ} (h : IsB v) (hv : v ≠ 0) :
    (formP v = 0 ↔ shape v 1 + shape v 2 = 0) ∧ (formQ v = 0 ↔ shape v 0 + shape v 2 = 0) ∧
      (formP v = formQ v ↔ shape v 0 + shape v 1 = 0) := by
  have hn := h.forms_ne hv
  obtain ⟨s1, s2, s3⟩ := sides hn
  have hp := (perim_pos hn).ne'
  have k : ∀ a b : ℝ, 2 * a = perim (formP v) (formQ v) * b → (a = 0 ↔ b = 0) := fun a b hab => by
    constructor
    · intro h0; rw [h0, mul_zero] at hab; exact (mul_eq_zero.1 hab.symm).resolve_left hp
    · intro h0; rw [h0, mul_zero] at hab; linarith
  exact ⟨norm_eq_zero.symm.trans (k _ _ s1), norm_eq_zero.symm.trans (k _ _ s2),
    sub_eq_zero.symm.trans (norm_eq_zero.symm.trans (k _ _ s3))⟩

end QOU.Brings.CurveChambers
