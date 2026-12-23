/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Topology.EMetricSpace.Lipschitz

/-!
# First-order Taylor bound for a curve with Lipschitz derivative

If `γ : ℝ → E` is differentiable and its derivative is `L`-Lipschitz, then
`‖γ b - γ a - (b - a) γ'(a)‖ ≤ 2 L (b - a)²` (`norm_sub_sub_smul_deriv_le`). For `a ≤ b` this is
the mean value inequality for `u ↦ γ u - (u - a) γ'(a)`, whose derivative has norm at most
`L (b - a)`; for `b < a` the roles swap and the change of base point costs one more `L (a - b)²`.

Archimedean step: T3 MathlibExt.norm_sub_sub_smul_deriv_le

No `sorry`, no axiom, no empirical input.
-/

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace MathlibExt

/-- **First-order Taylor bound for a curve with Lipschitz derivative.** -/
theorem norm_sub_sub_smul_deriv_le {γ : ℝ → E} (hd : Differentiable ℝ γ) {L : NNReal}
    (hL : LipschitzWith L (deriv γ)) (a b : ℝ) :
    ‖γ b - γ a - (b - a) • deriv γ a‖ ≤ 2 * L * (b - a) ^ 2 := by
  have one : ∀ a b : ℝ, a ≤ b → ‖γ b - γ a - (b - a) • deriv γ a‖ ≤ L * (b - a) ^ 2 := by
    intro a b hab
    let f : ℝ → E := fun u => γ u - (u - a) • deriv γ a
    have hf : ∀ x ∈ Icc a b, HasDerivWithinAt f (deriv γ x - deriv γ a) (Icc a b) x := by
      intro x _
      have h1 := (hd x).hasDerivAt
      have h2 := ((hasDerivAt_id x).sub_const a).smul_const (deriv γ a)
      simpa using (h1.sub h2).hasDerivWithinAt
    have hb : ∀ x ∈ Ico a b, ‖deriv γ x - deriv γ a‖ ≤ L * (b - a) := by
      intro x hx
      have := hL.dist_le_mul x a
      rw [dist_eq_norm, Real.dist_eq, abs_of_nonneg (by linarith [hx.1])] at this
      exact this.trans (mul_le_mul_of_nonneg_left (by linarith [hx.2]) L.2)
    have := norm_image_sub_le_of_norm_deriv_le_segment' hf hb b ⟨hab, le_rfl⟩
    simp only [f, sub_self, zero_smul, sub_zero] at this
    rw [show γ b - γ a - (b - a) • deriv γ a = γ b - (b - a) • deriv γ a - γ a by abel]
    calc _ ≤ L * (b - a) * (b - a) := this
      _ = L * (b - a) ^ 2 := by ring
  rcases le_total a b with hab | hba
  · exact (one a b hab).trans (by
      have := mul_nonneg (NNReal.coe_nonneg L) (sq_nonneg (b - a)); linarith)
  · have h1 := one b a hba
    have h2 : ‖deriv γ a - deriv γ b‖ ≤ L * (a - b) := by
      have := hL.dist_le_mul a b
      rwa [dist_eq_norm, Real.dist_eq, abs_of_nonneg (by linarith)] at this
    have e : γ b - γ a - (b - a) • deriv γ a =
        -(γ a - γ b - (a - b) • deriv γ b) + (a - b) • (deriv γ a - deriv γ b) := by
      simp only [smul_sub, sub_smul]; abel_nf
    rw [e]
    calc _ ≤ ‖γ a - γ b - (a - b) • deriv γ b‖ + ‖(a - b) • (deriv γ a - deriv γ b)‖ := by
          rw [← norm_neg (γ a - γ b - _)]; exact norm_add_le _ _
      _ ≤ L * (a - b) ^ 2 + (a - b) * (L * (a - b)) := by
          rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith)]
          exact add_le_add h1 (mul_le_mul_of_nonneg_left h2 (by linarith))
      _ = 2 * L * (b - a) ^ 2 := by ring

end MathlibExt
