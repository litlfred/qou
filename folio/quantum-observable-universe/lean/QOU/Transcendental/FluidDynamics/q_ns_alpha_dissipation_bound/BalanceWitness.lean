import QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound.AlphaGeOneOfAnomaly
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.FluidDynamics.DECNavierStokes

/-!
# `q_ns_alpha_dissipation_bound`, step 4 of 4: `balance_witness`

Split from `QOU.Transcendental.FluidDynamics.q_ns_alpha_dissipation_bound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 balance_witness
-/


namespace QOU.FluidDynamics.QNsAlphaDissipationBound

open MeasureTheory intervalIntegral


/-- Non-vacuity: constant enstrophy `c` with energy loss `2ν c T` satisfies the
energy equality, and the mean-value bound is attained (`M = c`). -/
theorem balance_witness (c ν T E₀ : ℝ) (hT : 0 < T) (hν : 0 < ν) :
    (E₀ - 2 * ν * c * T) + 2 * ν * (∫ _ in (0 : ℝ)..T, c) = E₀ ∧
      (E₀ - (E₀ - 2 * ν * c * T)) / (2 * ν * T) = c := by
  refine ⟨?_, ?_⟩
  · rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero]; ring
  · field_simp; ring


end QOU.FluidDynamics.QNsAlphaDissipationBound
