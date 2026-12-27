import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.LiftOfLogs

/-!
# The five-term relation for coherent logarithms in the upper half plane

Archimedean step: T3 altSum_logs_of_ftplus
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- The relation at a configuration in the upper half plane. -/
theorem altSum_logs_of_ftplus {x y : ℂ} (h : FTplus x y) {W : Fin 5 → ℂ × ℂ × ℂ} (hW : ∀ i, IsLift (W i)) (h1 : ∀ i, (W i).1 = five x y i)
    (hd : defect W = 0) : altSum W = 0 := by
  choose p hp using fun i => (hW i).2.2.1
  choose q hq using fun i => (hW i).2.2.2
  have e : W = shift p q (zeroLift x y) := funext fun i => by
    refine Prod.ext (h1 i) (Prod.ext ?_ ?_)
    · rw [hp i, h1 i]; rfl
    · rw [hq i, h1 i]; rfl
  have hd0 := (zeroLift_base h).1
  have hpi : (Real.pi * I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast Real.pi_ne_zero) I_ne_zero
  have key : ∀ n : ℤ, (n : ℂ) * (Real.pi * I) = 0 → n = 0 := fun n hn => by
    have := (mul_eq_zero.1 hn).resolve_right hpi
    exact_mod_cast this
  have h2 := fun j => (congrFun hd j).trans (congrFun hd0 j).symm
  rw [e] at h2 ⊢
  have e0 := h2 0
  have e1 := h2 1
  have e2 := h2 2
  have e3 := h2 3
  have e4 := h2 4
  simp only [defect, shift, shiftPt, Matrix.cons_val] at e0 e1 e2 e3 e4
  refine altSum_shift_of_inV h ⟨?_, ?_, ?_, ?_, ?_⟩
  · linarith [key (p 2 - (p 1 - p 0)) (by push_cast; linear_combination e0)]
  · linarith [key (p 3 - (p 1 - p 0 + q 1 - q 0)) (by push_cast; linear_combination e1)]
  · linarith [key (q 3 - (q 2 - q 1)) (by push_cast; linear_combination e2)]
  · linarith [key (p 4 - (q 1 - q 0)) (by push_cast; linear_combination e3)]
  · linarith [key (q 4 - (q 2 - q 1 - p 0)) (by push_cast; linear_combination e4)]

end ExtendedBloch
