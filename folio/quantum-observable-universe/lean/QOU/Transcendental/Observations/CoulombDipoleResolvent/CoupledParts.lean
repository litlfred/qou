import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledDerivIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledIntegrable
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The Coulomb dipole resolvent: `resC_parts`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_parts
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- Integration by parts against `r^{n+1} e^{−pr}`: no boundary terms. -/
theorem resC_parts {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) (n : ℕ) :
    ∫ r in Ioi (0:ℝ), r ^ (n + 1) * exp (-(p * r)) * deriv (resC β p κ) r
      = p * (∫ r in Ioi (0:ℝ), r ^ (n + 1) * exp (-(p * r)) * resC β p κ r)
        - (n + 1) * ∫ r in Ioi (0:ℝ), r ^ n * exp (-(p * r)) * resC β p κ r := by
  obtain ⟨C, m, hC, hm, hb⟩ := resC_bound hp hκ0 hβ
  have hR := resC_integrable hp hκ0 hβ
  have hu : ∀ x : ℝ, HasDerivAt (fun r : ℝ => r ^ (n + 1) * exp (-(p * r)))
      ((n + 1) * (x ^ n * exp (-(p * x))) - p * (x ^ (n + 1) * exp (-(p * x)))) x := fun x => by
    have hE : HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * x)) * -p) x := by
      simpa using (((hasDerivAt_id x).const_mul p).neg).exp
    refine ((hasDerivAt_pow (n + 1) x).mul hE).congr_deriv ?_
    push_cast [Nat.add_sub_cancel]
    ring
  have hlim : ∀ l : Filter ℝ, (∀ᶠ r in l, 0 < r) →
      Tendsto (fun r : ℝ => r ^ (n + 3) * exp (-((p + m) * r))) l (𝓝 0) →
      Tendsto ((fun r : ℝ => r ^ (n + 1) * exp (-(p * r))) * resC β p κ) l (𝓝 0) := by
    intro l hl h
    refine squeeze_zero_norm' ?_ (by simpa using h.const_mul C)
    filter_upwards [hl] with r hr
    rw [Pi.mul_apply, Real.norm_eq_abs, abs_mul,
      abs_of_pos (by positivity : 0 < r ^ (n + 1) * exp (-(p * r)))]
    calc _ ≤ r ^ (n + 1) * exp (-(p * r)) * (C * (r ^ 2 * exp (-(m * r)))) := by
          gcongr; exact (hb r hr).1
      _ = _ := by
        rw [show -((p + m) * r) = -(p * r) + -(m * r) by ring, exp_add]; ring
  have h0 : Tendsto (fun r : ℝ => r ^ (n + 3) * exp (-((p + m) * r))) (𝓝[>] 0) (𝓝 0) := by
    have : ContinuousAt (fun r : ℝ => r ^ (n + 3) * exp (-((p + m) * r))) 0 := by fun_prop
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
  have hi : Tendsto (fun r : ℝ => r ^ (n + 3) * exp (-((p + m) * r))) atTop (𝓝 0) := by
    refine (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero ((n + 3 : ℕ) : ℝ) (p + m)
      (by positivity)).congr fun r => ?_
    rw [neg_mul, rpow_natCast]
  have hu' : IntegrableOn (fun r => (n + 1 : ℝ) * (r ^ n * exp (-(p * r)) * resC β p κ r)
      - p * (r ^ (n + 1) * exp (-(p * r)) * resC β p κ r)) (Ioi 0) :=
    ((hR n).const_mul _).sub ((hR (n + 1)).const_mul _)
  have h := integral_Ioi_mul_deriv_eq_deriv_mul (fun x _ => hu x)
    (fun x hx => (resC_deriv hp hκ0 hβ hx).1) (resC_deriv_integrable hp hκ0 hβ (n + 1))
    (hu'.congr_fun (fun r _ => by simp only [Pi.mul_apply]; ring) measurableSet_Ioi)
    (hlim _ self_mem_nhdsWithin h0) (hlim _ (eventually_gt_atTop 0) hi)
  rw [h, ← MeasureTheory.integral_const_mul, ← MeasureTheory.integral_const_mul,
    ← MeasureTheory.integral_sub ((hR (n + 1)).const_mul _) ((hR n).const_mul _), sub_zero, zero_sub,
    ← MeasureTheory.integral_neg]
  refine setIntegral_congr_fun measurableSet_Ioi fun r _ => ?_
  ring

end QOU.Observations.CoulombDipoleResolvent
