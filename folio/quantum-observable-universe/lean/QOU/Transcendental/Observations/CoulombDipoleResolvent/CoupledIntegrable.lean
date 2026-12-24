import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.DecayBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpIntegral

/-!
# The Coulomb dipole resolvent: `resC_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- Every moment `rⁿ e^{−pr}` of `resC` is integrable. -/
theorem resC_integrable {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) (n : ℕ) :
    IntegrableOn (fun r => r ^ n * exp (-(p * r)) * resC β p κ r) (Ioi 0) := by
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  obtain ⟨C, m, hm, hb⟩ := chi_bound (ν := 2) (β := β) hκ0 ht hβ
  set A := |(1 - tS p κ) ^ 4 / (2 * κ)| with hA
  refine Integrable.mono' (((integral_pow_exp (n + 2) (by positivity : 0 < p + m)).1).const_mul (A * C))
    ?_ ?_
  · refine ContinuousOn.aestronglyMeasurable (fun x hx => ?_) measurableSet_Ioi
    obtain ⟨u', _, h, _, _⟩ := resC_ode hp hκ0 hβ (show (0:ℝ) < x from hx)
    exact ((by fun_prop : Continuous fun r : ℝ => r ^ n * exp (-(p * r))).continuousAt.mul
      (h x hx).continuousAt).continuousWithinAt
  · rw [ae_restrict_iff' measurableSet_Ioi]
    refine Eventually.of_forall fun r hr => ?_
    have hr' : (0:ℝ) < r := hr
    have h := hb r hr'
    rw [rpow_two] at h
    rw [Real.norm_eq_abs, resC, abs_mul (r ^ n * exp (-(p * r))), abs_mul ((1 - tS p κ) ^ 4 / (2 * κ)),
      abs_of_pos (by positivity : 0 < r ^ n * exp (-(p * r)))]
    calc _ ≤ r ^ n * exp (-(p * r)) * (A * (C * (r ^ 2 * exp (-(m * r))))) := by gcongr
      _ = _ := by
        rw [show -((p + m) * r) = -(p * r) + -(m * r) by ring, exp_add]; ring

end QOU.Observations.CoulombDipoleResolvent
