import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledParts
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPPairing

/-!
# The Coulomb dipole resolvent: `matPS_eq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 matPS_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The S channel**: `‖v‖² − k⟨v, (H − E + k)⁻¹v⟩ = (3/p − 4p²k M)/(3p² − k)`, with `k = κ² − p²` and `M` the P wave matrix element `matC` at the coupling of 2p. -/
theorem matPS_eq {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) (h1s : κ ≠ 2 * p) :
    3 / (4 * p ^ 3) - (κ ^ 2 - p ^ 2) * matPS p κ
      = (3 / p - 4 * p ^ 2 * (κ ^ 2 - p ^ 2) * matC (2 * p / κ) p κ) / (4 * p ^ 2 - κ ^ 2) := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have hd4 : 4 * p ^ 2 - κ ^ 2 ≠ 0 := by
    intro h
    have : (2 * p - κ) * (2 * p + κ) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact h1s (by linarith)
    · linarith
  have h := fun n => integral_pow_exp n (by positivity : 0 < 2 * p)
  have hR := resC_integrable hp hκ0 hβ
  have hR' := resC_deriv_integrable hp hκ0 hβ
  have hP := resC_parts hp hκ0 hβ
  have hM : ∫ r in Ioi (0:ℝ), r ^ 1 * exp (-(p * r)) * resC (2 * p / κ) p κ r = matC (2 * p / κ) p κ := by
    simp only [pow_one]; rfl
  set y := resC (2 * p / κ) p κ with hy
  set a := 1 / (κ ^ 2 - p ^ 2) with ha
  set b := 2 * p / (4 * p ^ 2 - κ ^ 2) with hb
  set c := 3 * p / (κ ^ 2 - p ^ 2) with hc
  have e : ∀ r ∈ Ioi (0:ℝ), gradS p r * resPS p κ r
      = ((9 * a - 3 * b * c) * (r ^ 2 * exp (-(2 * p * r)))
          + (-(6 * a * p) + b * c * p) * (r ^ 3 * exp (-(2 * p * r)))
          + a * p ^ 2 * (r ^ 4 * exp (-(2 * p * r))))
        + (b * p * (r ^ 2 * exp (-(p * r)) * deriv y r) + -(3 * b) * (r ^ 1 * exp (-(p * r)) * deriv y r)
          + (-(3 * b) * (r ^ 0 * exp (-(p * r)) * y r) + 7 * b * p * (r ^ 1 * exp (-(p * r)) * y r)
            + -(2 * b * p ^ 2) * (r ^ 2 * exp (-(p * r)) * y r))) := by
    intro r hr
    have hr' : r ≠ 0 := (show (0:ℝ) < r from hr).ne'
    have : exp (-(2 * p * r)) = exp (-(p * r)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [this, resPS, liftS, gradS, ← ha, ← hb, ← hc, ← hy]
    field_simp
    ring
  have i1 : IntegrableOn (fun r => (9 * a - 3 * b * c) * (r ^ 2 * exp (-(2 * p * r)))
      + (-(6 * a * p) + b * c * p) * (r ^ 3 * exp (-(2 * p * r)))) (Ioi 0) :=
    ((h 2).1.const_mul _).add ((h 3).1.const_mul _)
  have i2 : IntegrableOn (fun r => (9 * a - 3 * b * c) * (r ^ 2 * exp (-(2 * p * r)))
      + (-(6 * a * p) + b * c * p) * (r ^ 3 * exp (-(2 * p * r)))
      + a * p ^ 2 * (r ^ 4 * exp (-(2 * p * r)))) (Ioi 0) := i1.add ((h 4).1.const_mul _)
  have j1 : IntegrableOn (fun r => b * p * (r ^ 2 * exp (-(p * r)) * deriv y r)
      + -(3 * b) * (r ^ 1 * exp (-(p * r)) * deriv y r)) (Ioi 0) :=
    ((hR' 2).const_mul _).add ((hR' 1).const_mul _)
  have j2 : IntegrableOn (fun r => -(3 * b) * (r ^ 0 * exp (-(p * r)) * y r)
      + 7 * b * p * (r ^ 1 * exp (-(p * r)) * y r)) (Ioi 0) :=
    ((hR 0).const_mul _).add ((hR 1).const_mul _)
  have j3 : IntegrableOn (fun r => -(3 * b) * (r ^ 0 * exp (-(p * r)) * y r)
      + 7 * b * p * (r ^ 1 * exp (-(p * r)) * y r)
      + -(2 * b * p ^ 2) * (r ^ 2 * exp (-(p * r)) * y r)) (Ioi 0) := j2.add ((hR 2).const_mul _)
  have j4 : IntegrableOn (fun r => b * p * (r ^ 2 * exp (-(p * r)) * deriv y r)
      + -(3 * b) * (r ^ 1 * exp (-(p * r)) * deriv y r)
      + (-(3 * b) * (r ^ 0 * exp (-(p * r)) * y r) + 7 * b * p * (r ^ 1 * exp (-(p * r)) * y r)
        + -(2 * b * p ^ 2) * (r ^ 2 * exp (-(p * r)) * y r))) (Ioi 0) := j1.add j3
  have key : matPS p κ = a * (3 / (4 * p ^ 3)) + b * (2 * p * matC (2 * p / κ) p κ
      - p ^ 2 * (3 / (8 * p ^ 4 * (κ ^ 2 - p ^ 2))) - c * (3 / (8 * p ^ 3))) := by
    rw [matPS, setIntegral_congr_fun measurableSet_Ioi e, MeasureTheory.integral_add i2 j4,
      MeasureTheory.integral_add i1 ((h 4).1.const_mul _),
      MeasureTheory.integral_add ((h 2).1.const_mul _) ((h 3).1.const_mul _),
      MeasureTheory.integral_add j1 j3,
      MeasureTheory.integral_add ((hR' 2).const_mul _) ((hR' 1).const_mul _),
      MeasureTheory.integral_add j2 ((hR 2).const_mul _),
      MeasureTheory.integral_add ((hR 0).const_mul _) ((hR 1).const_mul _)]
    simp only [MeasureTheory.integral_const_mul]
    rw [hP 1, hP 0, hM, twoP_pairing hp hκ, (h 2).2, (h 3).2, (h 4).2]
    generalize matC (2 * p / κ) p κ = M
    generalize ∫ r in Ioi (0:ℝ), r ^ 0 * exp (-(p * r)) * y r = Z
    norm_num [Nat.factorial]
    field_simp
    ring
  rw [key, ha, hb, hc]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
