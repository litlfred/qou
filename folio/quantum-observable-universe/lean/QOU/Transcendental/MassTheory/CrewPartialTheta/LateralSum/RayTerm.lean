import QOU.Transcendental.MassTheory.CrewPartialTheta.LateralSum.ExpRot

/-!
# Resurgence of partial theta series: the lateral sums as ray integrals: `ray_term`

A step of `LateralSum`.

Archimedean step: T2 ray_term
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- One term of the ray integral, in the coordinate of the Laplace integral. -/
theorem ray_term {N b l : ℕ} (hN : 0 < N) (hb : 0 < b) (hl : 0 < l) (g : ℤ → ℂ) {x : ℂ} (hx : x ≠ 0)
    {ε β : ℝ} (hβ : β = π / 2 - x.arg - ε) (hε : Real.sin ε ≠ 0)
    (hxε : 0 < (exp (ε * I) * x).re) :
    2 / medConst (-3 / 2) * (dualCoeff N g (l * l) * ∫ s in Ioi (0 : ℝ),
      exp (-(I * rate N * (l * l : ℕ) * exp (-(β * I)) * s)) *
        (exp (-(β * I)) * (1 - toUpper b x * (exp (-(β * I)) * s)) ^ ((-(3 / 2) : ℝ) : ℂ))) =
    medCoeff N g l + medCoeff N g l * (3 / 2 * (exp (ε * I) / pole N b l) *
      ∫ t in Ioi (0 : ℝ), exp (-(exp (ε * I) * x * t)) *
        (1 - t * (exp (ε * I) / pole N b l)) ^ ((-(5 / 2) : ℝ) : ℂ)) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hl' : (0 : ℝ) < l := by exact_mod_cast hl
  have hπ := Real.pi_pos
  have hx' : 0 < ‖x‖ := norm_pos_iff.2 hx
  have hrate : 0 < rate N := by unfold rate; positivity
  set L : ℝ := rate N * (l * l : ℕ) with hL
  have hL0 : 0 < L := by rw [hL]; push_cast; positivity
  have hL' : (L : ℂ) ≠ 0 := by exact_mod_cast hL0.ne'
  set r : ℝ := ‖x‖ / L with hr
  have hr0 : 0 < r := by positivity
  set e := exp (ε * I) with he
  set v := exp (-(β * I)) with hv
  have k1 : I * v * ‖x‖ = e * x := by
    have h4 : (‖x‖ : ℂ) ≠ 0 := by exact_mod_cast hx'.ne'
    rw [hv, exp_rot hx hβ, ← he]; field_simp; rw [I_sq]; ring
  have k2 : I * L * v * r = e * x := by
    rw [← k1, hr]; push_cast; field_simp
  have hpole : (pole N b l : ℂ) = 2 * π * b * L := by
    rw [hL, pole, rate]; push_cast
    have : (N : ℂ) ≠ 0 := by exact_mod_cast hN'.ne'
    field_simp
  have k3 : toUpper b x * (v * r) = e / pole N b l := by
    rw [hpole, toUpper]
    have h3 : (2 * π * b : ℂ) ≠ 0 := by
      have : 0 < 2 * π * b := by positivity
      exact_mod_cast this.ne'
    have h4 : v * r = e * x / (I * L) := by rw [← k2]; field_simp
    rw [h4]; field_simp
  have h1 := integral_comp_mul_left_Ioi (fun s : ℝ => exp (-(I * rate N * (l * l : ℕ) * v * s)) *
    (v * (1 - toUpper b x * (v * s)) ^ ((-(3 / 2) : ℝ) : ℂ))) 0 hr0
  rw [mul_zero] at h1
  have h2 : ∀ t : ℝ, exp (-(I * rate N * (l * l : ℕ) * v * (r * t : ℝ))) *
      (v * (1 - toUpper b x * (v * (r * t : ℝ))) ^ ((-(3 / 2) : ℝ) : ℂ)) =
      v * (exp (-(e * x * t)) * (1 - t * (e / pole N b l)) ^ ((-(3 / 2) : ℝ) : ℂ)) := fun t => by
    rw [← k2, ← k3, hL]; push_cast
    rw [show toUpper b x * (v * (r * t)) = t * (toUpper b x * (v * r)) by ring,
      show I * rate N * (l * l) * v * (r * t) = I * (rate N * (l * l)) * v * r * t by ring]
    ring
  simp only [h2] at h1
  rw [integral_const_mul] at h1
  have h3 := (laplace_parts hxε (abs_pos.2 hε) (ray_props hε (pole_pos hN hb hl).le)).2.2
  rw [← he] at h3
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr0.ne'
  have h5 : ∫ s in Ioi (0 : ℝ), exp (-(I * rate N * (l * l : ℕ) * v * s)) *
        (v * (1 - toUpper b x * (v * s)) ^ ((-(3 / 2) : ℝ) : ℂ)) =
      r * v * ∫ t in Ioi (0 : ℝ), exp (-(e * x * t)) *
        (1 - t * (e / pole N b l)) ^ ((-(3 / 2) : ℝ) : ℂ) := by
    rw [mul_assoc (r : ℂ) v, h1, real_smul, ofReal_inv, mul_inv_cancel_left₀ hr']
  have h6 : (r * v : ℂ) = e * x / (I * L) := by rw [← k2]; field_simp
  rw [h5, h6, ← medCoeff_eq hN]
  have h7 : (I * rate N * (l * l : ℕ) : ℂ) = I * L := by rw [hL]; push_cast; ring
  rw [h7]
  linear_combination (2 / medConst (-3 / 2) * dualCoeff N g (l * l) / (I * L)) * h3

end MathlibExt.PartialTheta
