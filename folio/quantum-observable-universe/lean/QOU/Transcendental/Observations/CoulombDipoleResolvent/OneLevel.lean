import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The Coulomb dipole resolvent: `one_level`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 one_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- One level of excitation energy `x`: `∫₀^K x/(x + k) dk = x (ln(K + x) − ln x)`. -/
theorem one_level {x K : ℝ} (hx : 0 < x) (hK : 0 ≤ K) :
    ∫ k in (0:ℝ)..K, x / (x + k) = x * (log (K + x) - log x) := by
  have h : ∀ k ∈ uIcc (0:ℝ) K, HasDerivAt (fun k => x * log (x + k)) (x / (x + k)) k := by
    intro k hk
    rw [uIcc_of_le hK] at hk
    have h0 : x + k ≠ 0 := by linarith [hk.1]
    have := (((hasDerivAt_id k).const_add x).log h0).const_mul x
    simpa [div_eq_mul_inv] using this
  rw [integral_eq_sub_of_hasDerivAt h ?_]
  · rw [add_zero, add_comm x K]; ring
  · refine ContinuousOn.intervalIntegrable fun k hk => ?_
    rw [uIcc_of_le hK] at hk
    have h0 : x + k ≠ 0 := by linarith [hk.1]
    exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))

end QOU.Observations.CoulombDipoleResolvent
