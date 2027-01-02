/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# A constant separation has no square-root decay

Archimedean step: T3 `not_sqrt_decay` (continuity of the square root at the end time)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.StraightVortexPair

open Set

/-- A positive separation that does not change has no upper bound `c √(T - t)`. -/
theorem not_sqrt_decay {d₀ T c : ℝ} (hd : 0 < d₀) (hT : 0 < T) :
    ¬ ∀ t ∈ Ico 0 T, d₀ ≤ c * Real.sqrt (T - t) := by
  intro h
  have hlim : Filter.Tendsto (fun t => c * Real.sqrt (T - t)) (nhdsWithin T (Iio T))
      (nhds (c * Real.sqrt (T - T))) :=
    ((continuous_const.mul (Real.continuous_sqrt.comp (continuous_const.sub continuous_id))).tendsto
      T).mono_left nhdsWithin_le_nhds
  have : d₀ ≤ c * Real.sqrt (T - T) := ge_of_tendsto hlim <| by
    filter_upwards [Ico_mem_nhdsLT hT] with t ht using h t ht
  simp at this
  linarith

end QOU.FluidDynamics.StraightVortexPair
