import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffChange
import QOU.Transcendental.Observations.BetheLogSeries.OneSSeriesIdentity
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffLimit

/-!
# The Coulomb dipole resolvent: `bethe_log_oneS`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 bethe_log_oneS
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The Bethe logarithm of 1s from the radial equation.** With the cutoff `K`, `ln(K/p²) − p ∫₀^K (‖v‖² − k⟨v, (H − E + k)⁻¹v⟩) dk → 2 + 4 ln 2 + Σ_k (2/k − I_k)`. Here `1/(4p³) = ‖v‖²` (`dip_norm`) and `1/p = ⟨v, (H − E)v⟩` (`dip_form`). -/
theorem bethe_log_oneS {p : ℝ} (hp : 0 < p) :
    Tendsto (fun K : ℝ => log (K / p ^ 2)
        - p * ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k)))) atTop
      (𝓝 (2 + 4 * log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y))) := by
  refine cutoff_limit (Φ := fun K => p * ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k))))
    hp (fun ε h0 h1 => ?_) one_s_series_identity
  exact (cutoff_cov hp h0 h1).trans (integral_HH hp h0 h1)

end QOU.Observations.CoulombDipoleResolvent
