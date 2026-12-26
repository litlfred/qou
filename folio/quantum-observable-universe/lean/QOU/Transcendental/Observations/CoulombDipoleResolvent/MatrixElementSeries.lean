import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledSeries

/-!
# The Coulomb dipole resolvent: `matS_hasSum`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 matS_hasSum
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The matrix element of the resolvent on the 1s dipole, as a series over the levels `k = n + 2`. -/
theorem matS_hasSum {p κ : ℝ} (hp : 0 < p) (hκ : p < 2 * κ) :
    HasSum (fun n : ℕ => 6 * (2 * κ) ^ 3 / (p + κ) ^ 8 *
      (((n + 3).choose 3 : ℝ) * (tS p κ ^ 2) ^ n / (n + (2 - p / κ)))) (matS p κ) := by
  have hκ0 : 0 < κ := by linarith
  exact matC_hasSum (β := p / κ) hp hκ0 (by rw [div_lt_iff₀ hκ0]; linarith)

end QOU.Observations.CoulombDipoleResolvent
