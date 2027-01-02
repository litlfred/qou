import QOU.Transcendental.BringsSurface.CurveTriangulation.PowFiveFix
import QOU.BringsSurface.CurveTriangulation.ChamberCrossing

/-!
# The symmetries of the second corner

Archimedean step: T3 `IsModel.pow_four_fix`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides QOU.Brings.ChamberTable

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The symmetries of the second corner have order dividing four; an odd one has order four. -/
theorem IsModel.pow_four_fix (h : IsModel E) (S : Symmetries E) {g : Perm (Fin 5)} {x : X} (h0 : shape (E x) = corner ℝ 1) (hg : S.act g x = x) :
    g ^ 4 = 1 ∧ (Perm.sign g = -1 → g ^ 2 ≠ 1) := by
  obtain ⟨z1, z2, z3⟩ := forms_zero (h.isB x) (h.ne x)
  rw [h0] at z1 z2 z3
  obtain ⟨l, hl, h1⟩ := (h.act_laws S).2.2.2 _ _ hg
  have h4 : e4 (E x) ≠ 0 := fun k => by
    have := z1.1 (formP_eq_zero.2 k); simp [corner] at this
  have hPQ : formP (E x) ≠ formQ (E x) := fun k => by have := z3.1 k; simp [corner] at this
  refine ⟨h.eq_one_of_scale hPQ (by rw [comp_pow h1 4, (h.isB x).pow_four h1 h4]), fun hs h2 => ?_⟩
  obtain ⟨i, j, hij, hi, hj⟩ := odd_fix g (by rw [← pow_two]; exact h2) hs
  have key : ∀ i, g i = i → E x i ≠ 0 → False := fun i hi hv => by
    have a := congrFun h1 i
    simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, hi] at a
    have hl1 : l = 1 := mul_right_cancel₀ hv (by rw [one_mul]; exact a.symm)
    rw [hl1] at h1
    rw [h.eq_one_of_scale hPQ h1, Perm.sign_one] at hs
    exact absurd hs (by decide)
  by_cases hv : E x i = 0
  · exact key j hj fun hw => hij ((h.isB x).injective hPQ (hv.trans hw.symm))
  · exact key i hi hv

end QOU.Brings.CurveChambers
