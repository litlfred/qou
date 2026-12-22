import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesMono
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The energy estimate along a solution
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **Grönwall bound.** If `⟪F x, x⟫ ≤ g(t) |x|²` along the solution, `|v|` grows at
most like `exp ∫ g`. -/
lemma norm_sq_le {F : E → E} {v : ℝ → E} {T : ℝ} (h : Solves F v (Icc 0 T))
    {A a : ℝ → ℝ} (hA : ∀ t ∈ Icc 0 T, HasDerivWithinAt A (a t) (Icc 0 T) t)
    (hF : ∀ t ∈ Icc 0 T, ⟪F (v t), v t⟫ ≤ a t * ‖v t‖ ^ 2) {t : ℝ} (ht : t ∈ Icc 0 T) :
    ‖v t‖ ^ 2 ≤ Real.exp (2 * (A t - A 0)) * ‖v 0‖ ^ 2 := by
  have hd : ∀ s ∈ Icc 0 T, HasDerivWithinAt (fun s => Real.exp (-2 * A s) * ‖v s‖ ^ 2)
      (Real.exp (-2 * A s) * (-2 * a s) * ‖v s‖ ^ 2 +
        Real.exp (-2 * A s) * (2 * ⟪v s, F (v s)⟫)) (Icc 0 T) s := fun s hs =>
    (((hA s hs).const_mul (-2)).exp).mul (h s hs).norm_sq
  have anti : AntitoneOn (fun s => Real.exp (-2 * A s) * ‖v s‖ ^ 2) (Icc 0 T) := by
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc 0 T)
      (fun s hs => (hd s hs).continuousWithinAt)
      (fun s hs => (hd s (interior_subset hs)).mono interior_subset) (fun s hs => ?_)
    have := hF s (interior_subset hs)
    rw [real_inner_comm]
    nlinarith [Real.exp_pos (-2 * A s)]
  have h0 := anti ⟨le_rfl, ht.1.trans ht.2⟩ ht ht.1
  have e : Real.exp (2 * (A t - A 0)) = Real.exp (2 * A t) * Real.exp (-2 * A 0) := by
    rw [← Real.exp_add]; ring_nf
  have e' : Real.exp (2 * A t) * Real.exp (-2 * A t) = 1 := by
    rw [← Real.exp_add]; simp
  calc ‖v t‖ ^ 2 = Real.exp (2 * A t) * (Real.exp (-2 * A t) * ‖v t‖ ^ 2) := by
        rw [← mul_assoc, e', one_mul]
    _ ≤ Real.exp (2 * A t) * (Real.exp (-2 * A 0) * ‖v 0‖ ^ 2) :=
        mul_le_mul_of_nonneg_left h0 (Real.exp_pos _).le
    _ = _ := by rw [e, mul_assoc]

end QOU.FluidDynamics.FiniteRankFlow
