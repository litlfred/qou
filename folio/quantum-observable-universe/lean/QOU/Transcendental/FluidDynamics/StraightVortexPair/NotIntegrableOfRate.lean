/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.NonIntegrable

/-!
# A lower bound `c / (T - t)` makes the time integral diverge

Archimedean step: T3 `not_integrable_of_rate` (`1 / (t - T)` is not integrable at `T`)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.StraightVortexPair

open Set MeasureTheory

/-- **The lower bound `c / (T - t)` forces the time integral to diverge**: no function above
it is integrable up to `T`. -/
theorem not_integrable_of_rate {ω : ℝ → ℝ} {c T : ℝ} (hc : 0 < c) (hT : 0 < T)
    (h : ∀ t ∈ Ico 0 T, c / (T - t) ≤ ω t) : ¬ MeasureTheory.IntegrableOn ω (Ico 0 T) := by
  intro hω
  have hmeas : AEStronglyMeasurable (fun t : ℝ => (t - T)⁻¹) (volume.restrict (Ico 0 T)) :=
    ((measurable_id.sub_const T).inv).aestronglyMeasurable
  have hi : IntegrableOn (fun t : ℝ => (t - T)⁻¹) (Ico 0 T) := by
    refine (hω.const_mul c⁻¹).mono' hmeas ?_
    filter_upwards [ae_restrict_mem measurableSet_Ico] with t ht
    have hp : 0 < T - t := sub_pos.2 ht.2
    have := h t ht
    rw [Real.norm_eq_abs, abs_inv, abs_sub_comm, abs_of_pos hp]
    calc (T - t)⁻¹ = c⁻¹ * (c / (T - t)) := by field_simp
      _ ≤ _ := by gcongr
  have hi' : IntervalIntegrable (fun t : ℝ => (t - T)⁻¹) volume 0 T := by
    rw [intervalIntegrable_iff_integrableOn_Ico_of_le hT.le]; exact hi
  rw [intervalIntegrable_sub_inv_iff] at hi'
  rcases hi' with h0 | h0
  · exact hT.ne h0
  · exact h0 right_mem_uIcc

end QOU.FluidDynamics.StraightVortexPair
