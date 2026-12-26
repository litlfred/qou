import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The Coulomb dipole resolvent: `resPS_ladder`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resPS_ladder
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The ladder image of `resPS` has no second derivative left in it. -/
theorem resPS_ladder {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {r : ℝ} (hr : 0 < r) :
    deriv (resPS p κ) r + (2 * p - 1 / r) * resPS p κ r
      = 1 / (κ ^ 2 - p ^ 2) * ((2 * p * r - p ^ 2 * r ^ 2) * exp (-(p * r)))
        + 2 * p / (4 * p ^ 2 - κ ^ 2) * (r * exp (-(p * r))
          + (4 * p ^ 2 - κ ^ 2) * resC (2 * p / κ) p κ r
          - 3 * p / (κ ^ 2 - p ^ 2) * (p * r * exp (-(p * r)))) := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hb : 2 * (2 * p / κ * κ) = 4 * p := by field_simp; norm_num
  have hE : HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * r)) * -p) r := by
    simpa using (((hasDerivAt_id r).const_mul p).neg).exp
  have hv : HasDerivAt (gradS p) ((3 - 2 * p * r) * exp (-(p * r))
      + (3 * r - p * r ^ 2) * (exp (-(p * r)) * -p)) r := by
    refine HasDerivAt.mul ?_ hE
    refine (((hasDerivAt_id r).const_mul 3).sub ((hasDerivAt_pow 2 r).const_mul p)).congr_deriv ?_
    simp; ring
  have hf : HasDerivAt (fun x : ℝ => x * exp (-(p * x))) (exp (-(p * r)) + r * (exp (-(p * r)) * -p)) r := by
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (hasDerivAt_id r).mul hE
  have hinv : HasDerivAt (fun x : ℝ => 2 * p - 1 / x) (1 / r ^ 2) r := by
    refine (((hasDerivAt_inv hr.ne').const_sub (2 * p)).congr_deriv (by field_simp)).congr_of_eventuallyEq ?_
    exact Eventually.of_forall fun y => by simp
  obtain ⟨d1, d2⟩ := resC_deriv hp hκ0 hβ hr
  have hl : HasDerivAt (liftS p κ) _ r := d2.neg.add (hinv.mul d1)
  have h : HasDerivAt (resPS p κ) _ r := (hv.const_mul (1 / (κ ^ 2 - p ^ 2))).add
    ((hl.sub (hf.const_mul (3 * p / (κ ^ 2 - p ^ 2)))).const_mul (2 * p / (4 * p ^ 2 - κ ^ 2)))
  rw [h.deriv, hb, resPS, gradS, liftS]
  generalize 1 / (κ ^ 2 - p ^ 2) = a
  generalize 3 * p / (κ ^ 2 - p ^ 2) = c
  generalize 2 * p / (4 * p ^ 2 - κ ^ 2) = b
  have hr' := hr.ne'
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
