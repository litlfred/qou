/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic

/-!
# The shear flow with a jump

Archimedean step: T3 `not_continuousAt_jump` (a jump is a discontinuity)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RoughShear

/-- The velocity `(1, 0, 0)` where `y > 0` and `0` elsewhere. -/
noncomputable def jump (x : Fin 3 → ℝ) : Fin 3 → ℝ := if 0 < x 1 then ![1, 0, 0] else 0

theorem not_continuousAt_jump {x : Fin 3 → ℝ} (hx : x 1 = 0) : ¬ ContinuousAt jump x := by
  intro h
  have h1 : ContinuousAt (fun s : ℝ => jump (x + s • ![0, 1, 0]) 0) 0 := by
    have hp : Continuous fun s : ℝ => x + s • (![0, 1, 0] : Fin 3 → ℝ) := by fun_prop
    have : ContinuousAt jump ((fun s : ℝ => x + s • (![0, 1, 0] : Fin 3 → ℝ)) 0) := by
      simpa using h
    exact (continuous_apply 0).continuousAt.comp
      (ContinuousAt.comp (f := fun s : ℝ => x + s • (![0, 1, 0] : Fin 3 → ℝ)) this
        hp.continuousAt)
  have h0 : jump (x + (0 : ℝ) • ![0, 1, 0]) 0 = 0 := by simp [jump, hx]
  have h2 := h1.tendsto
  rw [h0] at h2
  have h3 := (h2.eventually (gt_mem_nhds (show (0 : ℝ) < 1 by norm_num))).filter_mono
    (nhdsWithin_le_nhds (s := Set.Ioi 0))
  obtain ⟨s, hs, hs0⟩ := (h3.and self_mem_nhdsWithin).exists
  have hs0' : (0 : ℝ) < s := hs0
  simp [jump, hx, hs0'] at hs

end QOU.FluidDynamics.RoughShear
