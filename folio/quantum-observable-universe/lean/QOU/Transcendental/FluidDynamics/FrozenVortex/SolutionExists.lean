/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.ODE.PicardLindelof
import QOU.Transcendental.FluidDynamics.FrozenVortex.SolutionUnique

/-!
# A bounded Lipschitz field has solutions on the whole interval

Through every point, at every time of a closed interval, there is a solution on the whole
interval, and it depends continuously on the time and the starting point.

Archimedean step: T3 solution_exists
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- **Existence near every starting point.** -/
theorem solution_exists {W : ℝ → E → E} {a b : ℝ} {K L : NNReal}
    (hW : ∀ s ∈ Icc a b, LipschitzWith K (W s)) (hc : ∀ x, ContinuousOn (fun s => W s x) (Icc a b))
    (hL : ∀ s ∈ Icc a b, ∀ x, ‖W s x‖ ≤ L) {t : ℝ} (ht : t ∈ Icc a b) (x₀ : E) :
    ∃ α : E × ℝ → E, (∀ x ∈ closedBall x₀ 1, α (x, t) = x ∧ Solves W a b fun s => α (x, s)) ∧
      ContinuousOn α (closedBall x₀ 1 ×ˢ Icc a b) := by
  have p : IsPicardLindelof W (⟨t, ht⟩ : Icc a b) x₀ (L * (b - a).toNNReal + 1) 1 L K :=
    { lipschitzOnWith := fun s hs => (hW s hs).lipschitzOnWith
      continuousOn := fun x _ => hc x
      norm_le := fun s hs x _ => hL s hs x
      mul_max_le := by
        have : max (b - t) (t - a) ≤ ((b - a).toNNReal : ℝ) :=
          (max_le (sub_le_sub_left ht.1 b) (sub_le_sub_right ht.2 a)).trans (Real.le_coe_toNNReal _)
        push_cast
        rw [add_sub_cancel_right]
        exact mul_le_mul_of_nonneg_left this L.2 }
  exact p.exists_forall_mem_closedBall_eq_hasDerivWithinAt_continuousOn

end QOU.FluidDynamics.FrozenVortex
