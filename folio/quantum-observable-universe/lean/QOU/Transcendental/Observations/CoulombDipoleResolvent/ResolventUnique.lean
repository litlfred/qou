import QOU.Transcendental.Observations.CoulombDipoleResolvent.DipoleOde
import QOU.Transcendental.Observations.CoulombDipoleResolvent.DecayBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.PositivePotential
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# The Coulomb dipole resolvent: `resS_unique`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resS_unique
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **Uniqueness**: a solution that vanishes at `0` and at `∞` is `resS`, for `κ ≥ p`. So `matS` is the matrix element of the resolvent, with no spectral theory. -/
theorem resS_unique {p κ : ℝ} (hp : 0 < p) (hκ : p ≤ κ) {u u' u'' : ℝ → ℝ}
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (u'' x) x)
    (hT : ∀ r, 0 < r → -u'' r + 2 / r ^ 2 * u r - 2 * p / r * u r + κ ^ 2 * u r = dip p r)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ r, 0 < r → u r = resS p κ r := by
  have hκ0 : 0 < κ := by linarith
  have ht : |tS p κ| < 1 := by
    have h := chart_abs (t := tS p κ) hp hκ0 (div_mul_cancel₀ _ (by positivity))
    exact abs_lt.2 h
  have hβ : p / κ < 2 := by rw [div_lt_iff₀ hκ0]; linarith
  obtain ⟨C, m, hm, hb⟩ := chi_bound (ν := 2) (β := p / κ) hκ0 ht hβ
  -- decay of the explicit solution
  have hsq0 : ∀ g : ℝ → ℝ, (∀ r, 0 < r → |g r| ≤ C * (r ^ (2:ℝ) * exp (-(m * r)))) →
      Tendsto g (𝓝[>] 0) (𝓝 0) ∧ Tendsto g atTop (𝓝 0) := by
    intro g hg
    constructor
    · have hc : Tendsto (fun r : ℝ => C * (r ^ (2:ℝ) * exp (-(m * r)))) (𝓝[>] 0) (𝓝 0) := by
        have : ContinuousAt (fun r : ℝ => C * (r ^ 2 * exp (-(m * r)))) 0 := by fun_prop
        have h := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
        simp only [rpow_two]; simpa using h
      refine squeeze_zero_norm' ?_ hc
      filter_upwards [self_mem_nhdsWithin] with r hr using hg r hr
    · have hc : Tendsto (fun r : ℝ => C * (r ^ (2:ℝ) * exp (-(m * r)))) atTop (𝓝 0) := by
        have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 2 m hm).const_mul C
        rw [mul_zero] at h
        refine h.congr fun r => ?_
        rw [neg_mul]
      refine squeeze_zero_norm' ?_ hc
      filter_upwards [eventually_gt_atTop 0] with r hr using hg r hr
  obtain ⟨d0, di⟩ := hsq0 _ hb
  have c0 : Tendsto (resS p κ) (𝓝[>] 0) (𝓝 0) := by
    (have hsf := d0.const_mul ((1 - tS p κ) ^ 4 / (2 * κ)); simp [resS] at hsf ⊢; exact hsf)
  have ci : Tendsto (resS p κ) atTop (𝓝 0) := by
    (have hsf := di.const_mul ((1 - tS p κ) ^ 4 / (2 * κ)); simp [resS] at hsf ⊢; exact hsf)
  -- derivatives of the explicit solution, from `resS_ode`
  have hex := fun r (hr : 0 < r) => resS_ode (κ := κ) hp (by linarith : p < 2 * κ) hr
  have hD1 : ∀ x, 0 < x → HasDerivAt (resS p κ) (deriv (resS p κ) x) x := by
    intro x hx
    obtain ⟨χ', _, h, _, _⟩ := hex x hx
    exact (h x hx).differentiableAt.hasDerivAt
  have hD2 : ∀ x, 0 < x → HasDerivAt (deriv (resS p κ))
      (2 / x ^ 2 * resS p κ x - 2 * p / x * resS p κ x + κ ^ 2 * resS p κ x - dip p x) x := by
    intro x hx
    obtain ⟨χ', χ'', h, h', e⟩ := hex x hx
    have hev : deriv (resS p κ) =ᶠ[𝓝 x] χ' := by
      filter_upwards [Ioi_mem_nhds hx] with y hy using (h y hy).deriv
    refine (h'.congr_of_eventuallyEq hev).congr_deriv ?_
    linarith
  have hV : ∀ x : ℝ, 0 < x → 0 < 2 / x ^ 2 - 2 * p / x + κ ^ 2 := by
    intro x hx
    have : 2 / x ^ 2 - 2 * p / x + κ ^ 2 = (2 * (1 / x - p / 2) ^ 2) + (κ ^ 2 - p ^ 2 / 2) := by
      field_simp; ring
    rw [this]; nlinarith [sq_nonneg (1 / x - p / 2)]
  have := unique_of_pos (u := fun x => u x - resS p κ x)
    (u' := fun x => u' x - deriv (resS p κ) x) hV
    (fun x hx => (h1 x hx).sub (hD1 x hx))
    (fun x hx => ((h2 x hx).sub (hD2 x hx)).congr_deriv (by have := hT x hx; linear_combination -this))
    (by simpa using h0.sub c0) (by simpa using hi.sub ci)
  intro r hr
  have := this r hr
  linarith

end QOU.Observations.CoulombDipoleResolvent
