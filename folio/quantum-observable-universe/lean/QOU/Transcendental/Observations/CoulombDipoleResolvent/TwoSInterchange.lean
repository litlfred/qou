import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSLevelSum
import QOU.Transcendental.Observations.CoulombDipoleResolvent.LevelsIntegral

/-!
# The Coulomb dipole resolvent: `integral_gTwo`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_gTwo
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The series of the 2s levels is integrable on `(0, 1)` and integrates term by term. -/
theorem integral_gTwo : IntegrableOn (fun z => ∑' n, gTwo n z) (Ioc 0 1) ∧
    HasSum (fun n => ∫ z in (0:ℝ)..1, gTwo n z) (∫ z in (0:ℝ)..1, ∑' n, gTwo n z) :=
  levels_integral (C := 24) (fun n => by unfold gTwo qq; fun_prop)
    fun _ h0 h1 => (gTwo_hasSum h0 h1).1

end QOU.Observations.CoulombDipoleResolvent
