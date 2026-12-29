import QOU.Transcendental.Observations.CoulombDipoleResolvent.LiftOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoPChannels
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PolyExpOde

/-!
# The Coulomb dipole resolvent: `resPS_ode`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resPS_ode
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The S channel resolvent**: `resPS` solves its radial equation at every photon energy except the one of the 1s level, `κ = 2p`. -/
theorem resPS_ode {p κ : ℝ} (hp : 0 < p) (hκ : p < κ) (h1s : κ ≠ 2 * p) {r : ℝ} (hr : 0 < r) :
    ∃ u' : ℝ → ℝ, ∃ u'' : ℝ, (∀ x, 0 < x → HasDerivAt (resPS p κ) (u' x) x) ∧
      HasDerivAt u' u'' r ∧
      -u'' - 4 * p / r * resPS p κ r + κ ^ 2 * resPS p κ r = gradS p r := by
  have hκ0 : 0 < κ := hp.trans hκ
  have hβ : 2 * p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  have hb : 2 * (2 * p / κ * κ) = 4 * p := by field_simp; norm_num
  have hd : κ ^ 2 - p ^ 2 ≠ 0 := by nlinarith
  have hd4 : 4 * p ^ 2 - κ ^ 2 ≠ 0 := by
    intro h
    have : (2 * p - κ) * (2 * p + κ) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact h1s (by linarith)
    · linarith
  have hinv : ∀ x : ℝ, 0 < x → HasDerivAt (fun x : ℝ => 2 * p - 1 / x) (1 / x ^ 2) x := fun x hx => by
    refine (((hasDerivAt_inv hx.ne').const_sub (2 * p)).congr_deriv (by field_simp)).congr_of_eventuallyEq ?_
    exact Eventually.of_forall fun y => by simp
  have hsq : HasDerivAt (fun x : ℝ => 1 / x ^ 2) (-2 / r ^ 3) r := by
    refine ((((hasDerivAt_pow 2 r).inv (by positivity))).congr_deriv ?_).congr_of_eventuallyEq ?_
    · field_simp; norm_num; ring
    · exact Eventually.of_forall fun y => by simp
  have hφ : HasDerivAt (fun x : ℝ => x * exp (-(p * x))) (exp (-(p * r)) + r * (exp (-(p * r)) * -p)) r := by
    have hE : HasDerivAt (fun x : ℝ => exp (-(p * x))) (exp (-(p * r)) * -p) r := by
      simpa using (((hasDerivAt_id r).const_mul p).neg).exp
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using (hasDerivAt_id r).mul hE
  obtain ⟨u', u'', h, h', e⟩ := lift_ode (g'' := -2 / r ^ 3) (c := κ ^ 2 - 4 * p ^ 2) hr
    (fun x hx => (resC_deriv hp hκ0 hβ hx).1)
    (fun x hx => (resC_deriv hp hκ0 hβ hx).2.congr_deriv (by rw [hb]; field_simp; ring))
    hinv hsq hφ
  obtain ⟨f', f'', hf, hf', ef⟩ := polyExp_ode 1 0 p 0 (4 * p) κ hr
  obtain ⟨v', v'', hv, hv', ev⟩ := polyExp_ode 3 (-p) p 0 (4 * p) κ hr
  set a := 1 / (κ ^ 2 - p ^ 2) with ha
  set b := 2 * p / (4 * p ^ 2 - κ ^ 2) with hbd
  set c := 3 * p / (κ ^ 2 - p ^ 2) with hc
  have hfun : resPS p κ = fun r => a * ((3 * r + -p * r ^ 2) * exp (-(p * r)))
      + b * ((-deriv (resC (2 * p / κ) p κ) r + (2 * p - 1 / r) * resC (2 * p / κ) p κ r)
        - c * ((1 * r + 0 * r ^ 2) * exp (-(p * r)))) := by
    funext x
    simp only [resPS, gradS, liftS]
    ring
  refine ⟨fun x => a * v' x + b * (u' x - c * f' x), _, fun x hx => ?_,
    (hv'.const_mul a).add ((h'.sub (hf'.const_mul c)).const_mul b), ?_⟩
  · rw [hfun]
    exact ((hv x).const_mul a).add (((h x hx).sub ((hf x).const_mul c)).const_mul b)
  · rw [hfun]
    simp only []
    generalize -deriv (resC (2 * p / κ) p κ) r + (2 * p - 1 / r) * resC (2 * p / κ) p κ r = Y at *
    have e1 : a * (κ ^ 2 - p ^ 2) = 1 := one_div_mul_cancel hd
    have e2 : b * (4 * p ^ 2 - κ ^ 2) = 2 * p := div_mul_cancel₀ _ hd4
    have e3 : c = 3 * p * a := by rw [hc, ha]; ring
    have hr' : r ≠ 0 := hr.ne'
    have e4 : (2 * p - 1 / r) ^ 2 - 1 / r ^ 2 + (κ ^ 2 - 4 * p ^ 2) = 0 / r ^ 2 - 4 * p / r + κ ^ 2 := by
      field_simp; ring
    rw [e4] at e
    have e5 : (2 * p - 1 / r) * (r * exp (-(p * r))) = (2 * p * r - 1) * exp (-(p * r)) := by
      field_simp
    rw [e5] at e
    have key : -(a * v'' + b * (u'' - c * f''))
        + (0 / r ^ 2 - 4 * p / r + κ ^ 2) * (a * ((3 * r + -p * r ^ 2) * exp (-(p * r)))
          + b * (Y - c * ((1 * r + 0 * r ^ 2) * exp (-(p * r)))))
        = gradS p r := by
      have : gradS p r = (3 * r - p * r ^ 2) * exp (-(p * r)) := rfl
      rw [this]
      have ev' : -v'' + (0 / r ^ 2 - 4 * p / r + κ ^ 2) * ((3 * r + -p * r ^ 2) * exp (-(p * r)))
          = (-4 * p + (κ ^ 2 - p ^ 2) * (3 * r + -p * r ^ 2)) * exp (-(p * r)) := by
        rw [ev]; ring
      have ef' : -f'' + (0 / r ^ 2 - 4 * p / r + κ ^ 2) * ((1 * r + 0 * r ^ 2) * exp (-(p * r)))
          = (-2 * p + (κ ^ 2 - p ^ 2) * r) * exp (-(p * r)) := by
        rw [ef]; ring
      rw [e3]
      have e1' : a * κ ^ 2 = 1 + a * p ^ 2 := by linear_combination e1
      linear_combination a * ev' + b * e - b * (3 * p * a) * ef'
        + ((3 * r - p * r ^ 2) - 3 * p * r * b) * exp (-(p * r)) * e1 + 2 * a * exp (-(p * r)) * e2
        + 2 * b * exp (-(p * r)) * e1
    linear_combination key

end QOU.Observations.CoulombDipoleResolvent
