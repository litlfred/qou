import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup

/-!
# Periodic extension of a smooth path that is constant near its ends: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth`.

-- Ref: standard; used for [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open Set Real Filter Topology

namespace QOU.TripleLinking

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A smooth step: `0` for `u ≤ 1/6` and `1` for `u ≥ 1/3`. -/
noncomputable def riseA (u : ℝ) : ℝ := smoothTransition (6 * u - 1)

/-- A smooth step: `0` for `u ≤ 2/3` and `1` for `u ≥ 5/6`. -/
noncomputable def riseB (u : ℝ) : ℝ := smoothTransition (6 * u - 4)

/-- `f` is a smooth step: `0` before `a` and `1` after `b`. -/
structure IsSmoothStep (f : ℝ → ℝ) (a b : ℝ) : Prop where
  cont : Continuous f
  smooth : ContDiff ℝ 1 f
  zero : ∀ {u : ℝ}, u ≤ a → f u = 0
  one : ∀ {u : ℝ}, b ≤ u → f u = 1

end QOU.TripleLinking
