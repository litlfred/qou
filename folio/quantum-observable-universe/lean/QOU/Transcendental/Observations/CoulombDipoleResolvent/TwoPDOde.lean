import QOU.Transcendental.Observations.CoulombDipoleResolvent.LiftOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpOde

/-!
# The Coulomb dipole resolvent: `resPD_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resPD_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The D channel resolvent**: `resPD` solves its radial equation at every photon energy `κ² − p² > 0`. -/
theorem resPD_ode {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) {r : ℝ} (hr : 0 < r) :
    ∃ u' : ℝ → ℝ, ∃ u'' : ℝ, (∀ x, 0 < x → HasDerivAt (resPD p κ) (u' x) x) ∧
      HasDerivAt u' u'' r ∧
      -u'' + 6 / r ^ 2 * resPD p κ r - 4 * p / r * resPD p κ r + κ ^ 2 * resPD p κ r = gradD p r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hb : 2 * (2 * p / κ * κ) = 4 * p := by field_simp; norm_num
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have hinv : ∀ x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => 2 / x - p) (-2 / x ^ 2) x := fun x hx => by
    refine ((((hasDerivAt_inv hx.ne').const_mul 2).sub_const p).congr_deriv
      (by field_simp)).congr_of_eventuallyEq ?_
    exact Eventually.of_forall fun y => by simp [div_eq_mul_inv]
  have hsq : HasDerivAt (fun x : ℝ => -2 / x ^ 2) (4 / r ^ 3) r := by
    refine ((((hasDerivAt_pow 2 r).inv (by positivity)).const_mul (-2)).congr_deriv ?_).congr_of_eventuallyEq ?_
    · field_simp; norm_num; ring
    · exact Eventually.of_forall fun y => by simp [div_eq_mul_inv]
  have hφ : HasDerivAt (fun x : ℝ => x * exp (-(p * x))) (exp (-(p * r)) + r * (exp (-(p * r)) * -p)) r := by
    have hE : HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * r)) * -p) r := by
      simpa using (((hasDerivAt_id r).const_mul p).neg).exp
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (hasDerivAt_id r).mul hE
  obtain ⟨u', u'', h, h', e⟩ := lift_ode (g'' := 4 / r ^ 3) (c := κ ^ 2 - p ^ 2) hr
    (fun x hx => (resC_deriv hp hκ0 hβ hx).1)
    (fun x hx => (resC_deriv hp hκ0 hβ hx).2.congr_deriv (by rw [hb]; field_simp; ring))
    hinv hsq hφ
  obtain ⟨v', v'', hv, hv', ev⟩ := polyExp_ode 0 (-p) p 6 (4 * p) κ hr
  set a := 1 / (κ ^ 2 - p ^ 2) with ha
  have hfun : resPD p κ = fun r => a * ((0 * r + -p * r ^ 2) * exp (-(p * r)))
      + a * (4 * p) * (-deriv (resC (2 * p / κ) p κ) r + (2 / r - p) * resC (2 * p / κ) p κ r) := by
    funext x
    simp only [resPD, gradD, liftD]
    ring
  refine ⟨fun x => a * v' x + a * (4 * p) * u' x, _, fun x hx => ?_,
    (hv'.const_mul a).add (h'.const_mul (a * (4 * p))), ?_⟩
  · rw [hfun]
    exact ((hv x).const_mul a).add ((h x hx).const_mul (a * (4 * p)))
  · rw [hfun]
    simp only []
    generalize -deriv (resC (2 * p / κ) p κ) r + (2 / r - p) * resC (2 * p / κ) p κ r = Y at *
    have e1 : a * (κ ^ 2 - p ^ 2) = 1 := one_div_mul_cancel hd
    have hr' : r ≠ 0 := hr.ne'
    have e4 : (2 / r - p) ^ 2 - -2 / r ^ 2 + (κ ^ 2 - p ^ 2) = 6 / r ^ 2 - 4 * p / r + κ ^ 2 := by
      field_simp; ring
    have e5 : (2 / r - p) * (r * exp (-(p * r))) = (2 - p * r) * exp (-(p * r)) := by
      field_simp
    rw [e4, e5] at e
    have ev' : -v'' + (6 / r ^ 2 - 4 * p / r + κ ^ 2) * ((0 * r + -p * r ^ 2) * exp (-(p * r)))
        = (-4 * p + (κ ^ 2 - p ^ 2) * (-p * r ^ 2)) * exp (-(p * r)) := by
      rw [ev]; field_simp; ring
    have : gradD p r = -(p * r ^ 2) * exp (-(p * r)) := rfl
    rw [this]
    linear_combination a * ev' + a * (4 * p) * e - p * r ^ 2 * exp (-(p * r)) * e1

end QOU.Observations.CoulombDipoleResolvent
