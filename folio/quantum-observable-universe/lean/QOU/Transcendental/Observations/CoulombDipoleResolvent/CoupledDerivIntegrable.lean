import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpIntegral

/-!
# The Coulomb dipole resolvent: `resC_deriv_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_deriv_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- Every moment `rⁿ e^{−pr}` of the derivative of `resC` is integrable. -/
theorem resC_deriv_integrable {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) (n : ℕ) :
    IntegrableOn (fun r => r ^ n * exp (-(p * r)) * deriv (resC β p κ) r) (Ioi 0) := by
  obtain ⟨C, m, hC, hm, hb⟩ := resC_bound hp hκ0 hβ
  have i1 := (integral_pow_exp (n + 1) (by positivity : 0 < p + m)).1
  have i2 := (integral_pow_exp (n + 2) (by positivity : 0 < p + m)).1
  refine Integrable.mono' ((i1.add i2).const_mul C) ?_ ?_
  · refine ContinuousOn.aestronglyMeasurable (fun x hx => ?_) measurableSet_Ioi
    exact ((by fun_prop : Continuous fun r : ℝ => r ^ n * exp (-(p * r))).continuousAt.mul
      (resC_deriv hp hκ0 hβ hx).2.continuousAt).continuousWithinAt
  · rw [ae_restrict_iff' measurableSet_Ioi]
    refine Eventually.of_forall fun r hr => ?_
    have hr' : (0:ℝ) < r := hr
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : 0 < r ^ n * exp (-(p * r)))]
    calc _ ≤ r ^ n * exp (-(p * r)) * (C * ((r + r ^ 2) * exp (-(m * r)))) := by
          gcongr; exact (hb r hr').2
      _ = _ := by
        simp only [Pi.add_apply]
        rw [show -((p + m) * r) = -(p * r) + -(m * r) by ring, exp_add]; ring

end QOU.Observations.CoulombDipoleResolvent
