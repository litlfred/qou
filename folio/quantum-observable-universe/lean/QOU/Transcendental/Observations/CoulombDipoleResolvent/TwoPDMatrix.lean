import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledParts
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPPairing

/-!
# The Coulomb dipole resolvent: `matPD_eq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 matPD_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The D channel**: `‖v‖² − k⟨v, (H − E + k)⁻¹v⟩ = 16p² M − 3/(pk)`, with `k = κ² − p²` and `M` the P wave matrix element `matC` at the coupling of 2p. -/
theorem matPD_eq {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) :
    3 / (4 * p ^ 3) - (κ ^ 2 - p ^ 2) * matPD p κ
      = 16 * p ^ 2 * matC (2 * p / κ) p κ - 3 / (p * (κ ^ 2 - p ^ 2)) := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have h := fun n => integral_pow_exp n (by positivity : 0 < 2 * p)
  have hR := resC_integrable hp hκ0 hβ
  have hR' := resC_deriv_integrable hp hκ0 hβ
  have hP := resC_parts hp hκ0 hβ
  have hM : ∫ r in Ioi (0:ℝ), r ^ 1 * exp (-(p * r)) * resC (2 * p / κ) p κ r = matC (2 * p / κ) p κ := by
    simp only [pow_one]; rfl
  set y := resC (2 * p / κ) p κ with hy
  set a := 1 / (κ ^ 2 - p ^ 2) with ha
  have e : ∀ r ∈ Ioi (0:ℝ), gradD p r * resPD p κ r
      = a * p ^ 2 * (r ^ 4 * exp (-(2 * p * r)))
        + (4 * a * p ^ 2 * (r ^ 2 * exp (-(p * r)) * deriv y r)
          + (-(8 * a * p ^ 2) * (r ^ 1 * exp (-(p * r)) * y r)
            + 4 * a * p ^ 3 * (r ^ 2 * exp (-(p * r)) * y r))) := by
    intro r hr
    have hr' : r ≠ 0 := (show (0:ℝ) < r from hr).ne'
    have : exp (-(2 * p * r)) = exp (-(p * r)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
    rw [this, resPD, liftD, gradD, ← ha, ← hy]
    field_simp
    ring
  have j2 : IntegrableOn (fun r => -(8 * a * p ^ 2) * (r ^ 1 * exp (-(p * r)) * y r)
      + 4 * a * p ^ 3 * (r ^ 2 * exp (-(p * r)) * y r)) (Ioi 0) :=
    ((hR 1).const_mul _).add ((hR 2).const_mul _)
  have j4 : IntegrableOn (fun r => 4 * a * p ^ 2 * (r ^ 2 * exp (-(p * r)) * deriv y r)
      + (-(8 * a * p ^ 2) * (r ^ 1 * exp (-(p * r)) * y r)
        + 4 * a * p ^ 3 * (r ^ 2 * exp (-(p * r)) * y r))) (Ioi 0) := ((hR' 2).const_mul _).add j2
  have key : matPD p κ = a * (3 / (4 * p ^ 3)) + a * p ^ 2 * (8 * p * (3 / (8 * p ^ 4 * (κ ^ 2 - p ^ 2)))
      - 16 * matC (2 * p / κ) p κ) := by
    rw [matPD, setIntegral_congr_fun measurableSet_Ioi e,
      MeasureTheory.integral_add ((h 4).1.const_mul _) j4,
      MeasureTheory.integral_add ((hR' 2).const_mul _) j2,
      MeasureTheory.integral_add ((hR 1).const_mul _) ((hR 2).const_mul _)]
    simp only [MeasureTheory.integral_const_mul]
    rw [hP 1, hM, twoP_pairing hp hκ, (h 4).2]
    generalize matC (2 * p / κ) p κ = M
    norm_num [Nat.factorial]
    field_simp
    ring
  rw [key, ha]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
