import QOU.Transcendental.MathlibExt.Polylog.Basic.HasDerivAtPolylogTsum
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Core.PolylogTermAlgebra
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `Basic`, step 21 of 36: `mul_tsum_deriv_eq`

Split from `QOU.Transcendental.MathlibExt.Polylog.Basic` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `Basic.lean`, which holds step 1.

Archimedean step: T2 mul_tsum_deriv_eq
-/

namespace Polylog
open Complex

/-- For `s ≥ 1`, `z` times the differentiated series is `Li_{s-1} z`. -/
theorem mul_tsum_deriv_eq (s : ℕ) (hs : 1 ≤ s) (z : ℂ) :
    z * ∑' n : ℕ, ((n + 1 : ℕ) : ℂ) * z ^ n / ((n + 1 : ℕ) : ℂ) ^ s = polylog (s - 1) z := by
  rw [← tsum_mul_left, polylog]
  refine tsum_congr fun n => ?_
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  have hc : ((n + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  rw [Nat.add_sub_cancel, pow_succ]
  field_simp
  ring

end Polylog
