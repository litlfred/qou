import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPPairing

/-!
# The Coulomb dipole resolvent: `matTwo_eq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 matTwo_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The 2s matrix element is four times the 1s one at the 2s coupling, less the 2p level.** -/
theorem matTwo_eq {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) :
    matTwo p κ = 4 * matC (2 * p / κ) p κ - 3 / (4 * p ^ 3 * (κ ^ 2 - p ^ 2)) := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have h := fun n => integral_pow_exp n (by positivity : 0 < 2 * p)
  have hR := resC_integrable hp hκ0 hβ
  set c := p / (κ ^ 2 - p ^ 2) with hc
  have e : ∀ r ∈ Ioi (0:ℝ), dipTwo p r * resTwo p κ r
      = (4 * (dip p r * resC (2 * p / κ) p κ r)
          - 2 * p * (r ^ 2 * exp (-(p * r)) * resC (2 * p / κ) p κ r))
        - (2 * c * (r ^ 3 * exp (-(2 * p * r))) - c * p * (r ^ 4 * exp (-(2 * p * r)))) := by
    intro r _
    have : exp (-(2 * p * r)) = exp (-(p * r)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [this, dipTwo, resTwo, dip]; ring
  have i1 : IntegrableOn (fun r => dip p r * resC (2 * p / κ) p κ r) (Ioi 0) := by
    simpa only [dip, pow_one] using hR 1
  have j1 : IntegrableOn (fun r => 4 * (dip p r * resC (2 * p / κ) p κ r)
      - 2 * p * (r ^ 2 * exp (-(p * r)) * resC (2 * p / κ) p κ r)) (Ioi 0) :=
    (i1.const_mul _).sub ((hR 2).const_mul _)
  have j2 : IntegrableOn (fun r => 2 * c * (r ^ 3 * exp (-(2 * p * r)))
      - c * p * (r ^ 4 * exp (-(2 * p * r)))) (Ioi 0) :=
    ((h 3).1.const_mul _).sub ((h 4).1.const_mul _)
  rw [matTwo, setIntegral_congr_fun measurableSet_Ioi e, MeasureTheory.integral_sub j1 j2,
    MeasureTheory.integral_sub (i1.const_mul _) ((hR 2).const_mul _),
    MeasureTheory.integral_sub ((h 3).1.const_mul _) ((h 4).1.const_mul _),
    MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul,
    MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul,
    twoP_pairing hp hκ, (h 3).2, (h 4).2, ← matC, hc]
  norm_num [Nat.factorial]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
