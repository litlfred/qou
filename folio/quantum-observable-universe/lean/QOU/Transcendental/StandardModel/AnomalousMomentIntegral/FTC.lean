/-
  The derivative-GDH integral for the electron anomalous moment, one step:
  the fundamental theorem of calculus on [ε, T]. Part of the chain under `QOU.Transcendental.StandardModel.AnomalousMomentIntegral`;
  the root module states the result and its sources.

  Archimedean step: T3 integral_eq_F_sub
-/
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.Deriv

open Real Filter Topology

namespace QOU.Transcendental.StandardModel.AnomalousMomentIntegral

theorem integral_eq_F_sub {ε T : ℝ} (hε : 0 < ε) (hεT : ε ≤ T) :
    ∫ x in ε..T, g x / x ^ 2 = F T - F ε := by
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
  · intro x hx
    rw [Set.uIcc_of_le hεT] at hx
    exact hasDerivAt_F (lt_of_lt_of_le hε hx.1)
  · apply ContinuousOn.intervalIntegrable
    intro x hx
    rw [Set.uIcc_of_le hεT] at hx
    have hx0 : 0 < x := lt_of_lt_of_le hε hx.1
    apply ContinuousAt.continuousWithinAt
    unfold g
    have hu : (1 + 2 * x) ≠ 0 := by linarith
    have hu' : 0 < 1 + 2 * x := by linarith
    fun_prop (disch := first | exact hx0.ne' | exact hu | exact hu'.ne' | positivity)

end QOU.Transcendental.StandardModel.AnomalousMomentIntegral
