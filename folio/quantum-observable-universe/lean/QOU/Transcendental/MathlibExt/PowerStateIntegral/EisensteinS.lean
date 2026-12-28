import QOU.Transcendental.MathlibExt.PowerStateIntegral.EulerDeriv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EulerCubeInversion

/-!
# The transformation of the Eisenstein series of weight two

One step of `PowerStateIntegral.lean`.

Take the logarithmic derivative of the inversion law of `(q; q)_∞³`.

Archimedean step: T3 eisenstein_S
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric
open MathlibExt.QPochhammerTheta (qPochInf)

/-- **`E₂(−1/τ)/τ = τ E₂(τ) + 6/(πi)`** for `E₂ = 1 − 24 L₂`. -/
theorem eisenstein_S {τ : ℂ} (hτ : 0 < τ.im) :
    (1 - 24 * lamTwoInf (e (-1 / τ))) / τ = τ * (1 - 24 * lamTwoInf (e τ)) + 6 / (Real.pi * I) := by
  have t0 : τ ≠ 0 := by rintro rfl; simp at hτ
  have hτ' : 0 < (-1 / τ).im := by
    rw [neg_div, neg_im, one_div, inv_im, neg_div, neg_neg]
    exact div_pos hτ (normSq_pos.2 t0)
  have lt : ∀ x : ℂ, 0 < x.im → ‖e x‖ < 1 := fun x hx => by
    have : ‖e x‖ = Real.exp (-(2 * Real.pi * x.im)) := by unfold e; rw [norm_exp]; congr 1; simp
    rw [this, Real.exp_lt_one_iff]
    have := mul_pos Real.pi_pos hx
    linarith
  have P0 : qPochInf (e τ) (e τ) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero (lt τ hτ) (lt τ hτ)
  have P0' : qPochInf (e (-1 / τ)) (e (-1 / τ)) ≠ 0 :=
    MathlibExt.QEulerSeries.pochInf_ne_zero (lt _ hτ') (lt _ hτ')
  -- the factor
  have sl : -I * τ ∈ slitPlane := Or.inl (by simpa using hτ)
  obtain ⟨g, hg⟩ : ∃ g : ℂ → ℂ, g = fun τ => (-I * τ) ^ (1 / 2 : ℂ) * e (((τ - 1) / 2) ^ 2 / (2 * τ)) := ⟨_, rfl⟩
  have g0 : g τ ≠ 0 := by
    rw [hg]
    refine mul_ne_zero ?_ (exp_ne_zero _)
    rw [Ne, cpow_eq_zero_iff]
    exact fun h => slitPlane_ne_zero sl h.1
  have dg : HasDerivAt g (g τ * (1 / (2 * τ) + 2 * Real.pi * I * ((1 - 1 / τ ^ 2) / 8))) τ := by
    have d1 : HasDerivAt (fun τ : ℂ => (-I * τ) ^ (1 / 2 : ℂ)) ((-I * τ) ^ (1 / 2 : ℂ) * (1 / (2 * τ))) τ := by
      refine (((hasDerivAt_id τ).const_mul (-I)).cpow_const (c := (1 / 2 : ℂ)) sl).congr_deriv ?_
      have n := slitPlane_ne_zero sl
      simp only [id]
      rw [cpow_sub _ _ n, cpow_one]
      have := I_ne_zero
      field_simp
    have d2 : HasDerivAt (fun τ : ℂ => ((τ - 1) / 2) ^ 2 / (2 * τ)) ((1 - 1 / τ ^ 2) / 8) τ := by
      refine (((((hasDerivAt_id τ).sub_const 1).div_const 2).fun_pow 2).fun_div ((hasDerivAt_id τ).const_mul 2)
        (mul_ne_zero two_ne_zero t0)).congr_deriv ?_
      simp only [id]
      field_simp
      ring
    have d3 := (d2.const_mul (2 * Real.pi * I)).cexp
    rw [hg]
    refine (d1.fun_mul d3).congr_deriv ?_
    unfold e
    ring
  have dl := ((euler_deriv hτ').comp τ (((hasDerivAt_id τ).fun_inv t0).const_mul (-1))).fun_pow 3
  have dr := ((hasDerivAt_id τ).fun_mul dg).fun_mul ((euler_deriv hτ).fun_pow 3)
  have ev : (fun x : ℂ => id x * g x * qPochInf (e x) (e x) ^ 3) =ᶠ[𝓝 τ]
      fun x => ((fun τ => qPochInf (e τ) (e τ)) ∘ fun x => -1 * (id x)⁻¹) x ^ 3 := by
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hτ] with x hx
    have h := euler_cube_S (τ := x) hx
    simp only [Function.comp, id]
    rw [← div_eq_mul_inv, h, hg]
  have key := (dl.congr_of_eventuallyEq ev).unique dr
  have cub := euler_cube_S hτ
  have cub' : qPochInf (e (-1 / τ)) (e (-1 / τ)) ^ 3 = τ * g τ * qPochInf (e τ) (e τ) ^ 3 := by rw [cub, hg]
  simp only [Function.comp, id] at key
  rw [show 3 - 1 = 2 from rfl, Nat.cast_ofNat] at key
  generalize lamTwoInf (e (-1 / τ)) = L' at *
  generalize lamTwoInf (e τ) = L at *
  generalize qPochInf (e (-1 / τ)) (e (-1 / τ)) = P' at *
  generalize qPochInf (e τ) (e τ) = P at *
  generalize g τ = G at *
  have E : P' ^ 3 * (-(6 * Real.pi * I * L' / τ ^ 2)) =
      P' ^ 3 * (3 / (2 * τ) + Real.pi * I / 4 * (1 - 1 / τ ^ 2) - 6 * Real.pi * I * L) := by
    have h : τ * G * P ^ 3 * (3 / (2 * τ) + Real.pi * I / 4 * (1 - 1 / τ ^ 2) - 6 * Real.pi * I * L) =
        (1 * G + τ * (G * (1 / (2 * τ) + 2 * Real.pi * I * ((1 - 1 / τ ^ 2) / 8)))) * P ^ 3 +
          τ * G * (3 * P ^ 2 * -(2 * Real.pi * I * L * P)) := by
      field_simp
      ring
    linear_combination key - h - (3 / (2 * τ) + Real.pi * I / 4 * (1 - 1 / τ ^ 2) - 6 * Real.pi * I * L) * cub'
  have E' := mul_left_cancel₀ (pow_ne_zero 3 P0') E
  have pi0 : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have I0 := I_ne_zero
  have m := congrArg (fun x => 4 * τ / (Real.pi * I) * x) E'
  dsimp only at m
  have a1 : 4 * τ / (Real.pi * I) * (-(6 * Real.pi * I * L' / τ ^ 2)) = -(24 * L' / τ) := by field_simp; ring
  have a2 : 4 * τ / (Real.pi * I) * (3 / (2 * τ) + Real.pi * I / 4 * (1 - 1 / τ ^ 2) - 6 * Real.pi * I * L) =
      6 / (Real.pi * I) + (τ - 1 / τ) - 24 * τ * L := by field_simp; ring
  rw [a1, a2] at m
  linear_combination m

end Complex.Faddeev
