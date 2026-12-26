import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffChange
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CutoffSeries

/-!
# The Coulomb dipole resolvent: `cutoff_scale`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 cutoff_scale
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set

/-- The low-energy sum depends on the cutoff only through its size in rydbergs. -/
theorem cutoff_scale {p z : ℝ} (hp : 0 < p) (hz : 0 < z) :
    p * ∫ k in (0:ℝ)..p ^ 2 * z, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k)))
      = 1 * ∫ k in (0:ℝ)..z, (1 / (4 * 1 ^ 3) - k * matS 1 (√(1 ^ 2 + k))) := by
  have hx : 0 < 1 + z := by positivity
  have hs : 0 < √(1 + z) := Real.sqrt_pos.2 hx
  have hsq : (1 / √(1 + z)) ^ 2 = 1 / (1 + z) := by
    rw [div_pow, one_pow, Real.sq_sqrt hx.le]
  have h0 : 0 < 1 / √(1 + z) := by positivity
  have h1 : 1 / √(1 + z) < 1 := by
    refine lt_of_pow_lt_pow_left₀ 2 zero_le_one ?_
    rw [hsq, one_pow, div_lt_one hx]; linarith
  have e : 1 / (1 / √(1 + z)) ^ 2 - 1 = z := by rw [hsq, one_div_one_div]; ring
  have a := (cutoff_cov hp h0 h1).trans (integral_HH hp h0 h1)
  have b := (cutoff_cov one_pos h0 h1).trans (integral_HH one_pos h0 h1)
  rw [e] at a b
  rw [show (1:ℝ) ^ 2 * z = z by ring] at b
  rw [a, b]

end QOU.Observations.CoulombDipoleResolvent
