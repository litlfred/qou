/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

/-!
# Gronwall with an integrating factor

Archimedean step: T3 `le_mul_exp` (monotonicity from the sign of the derivative)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EnstrophyGronwall

open Set

/-- If `f' ≤ g' f` and `f ≥ 0`, then `f(t) ≤ f(0) exp(g(t) - g(0))`. -/
theorem le_mul_exp {f f' g g' : ℝ → ℝ} {T : ℝ}
    (hf : ∀ t ∈ Icc 0 T, HasDerivAt f (f' t) t) (hg : ∀ t ∈ Icc 0 T, HasDerivAt g (g' t) t)
    (h : ∀ t ∈ Icc 0 T, f' t ≤ g' t * f t) {t : ℝ} (ht : t ∈ Icc 0 T) :
    f t ≤ f 0 * Real.exp (g t - g 0) := by
  have hd : ∀ s ∈ Icc 0 T, HasDerivAt (fun s => f s * Real.exp (-g s))
      (f' s * Real.exp (-g s) + f s * (Real.exp (-g s) * -g' s)) s := fun s hs =>
    (hf s hs).mul (hg s hs).neg.exp
  have anti : AntitoneOn (fun s => f s * Real.exp (-g s)) (Icc 0 T) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc 0 T)
      (fun s hs => (hd s hs).continuousAt.continuousWithinAt)
      (fun s hs => (hd s (interior_subset hs)).differentiableAt.differentiableWithinAt) ?_
    intro s hs
    have hs' := interior_subset hs
    rw [(hd s hs').deriv]
    have := mul_le_mul_of_nonneg_right (h s hs') (Real.exp_pos (-g s)).le
    nlinarith
  have h0 : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, ht.1.trans ht.2⟩
  have := anti h0 ht ht.1
  simp only at this
  calc f t = f t * Real.exp (-g t) * Real.exp (g t) := by
        rw [mul_assoc, ← Real.exp_add]; simp
    _ ≤ f 0 * Real.exp (-g 0) * Real.exp (g t) := by gcongr
    _ = _ := by rw [mul_assoc, ← Real.exp_add]; ring_nf

end QOU.FluidDynamics.EnstrophyGronwall
