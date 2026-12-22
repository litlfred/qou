import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableDerivBound
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 3 of 13: `smul_deriv_series`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 smul_deriv_series
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- `t · ∑ n t^{n-1} H_n = ∑ n t^n H_n`. -/
theorem smul_deriv_series (H : ℕ → R) (t : ℝ) :
    t • ∑' n : ℕ, ((n : ℝ) * t ^ (n - 1)) • H n = ∑' n : ℕ, ((n : ℝ) * t ^ n) • H n := by
  rw [← tsum_const_smul'']
  refine tsum_congr fun n => ?_
  rw [smul_smul]
  rcases n with _ | n
  · simp
  · congr 1; simp only [Nat.add_sub_cancel]; push_cast; ring
end QOU.KZ.FuchsianAnalytic
