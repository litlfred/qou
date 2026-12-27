import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.EvenPeriodicNaturalBoundary

/-!
# Resurgence of partial theta series: the right half-plane

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.ray_vertical
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The vertical ray integral, as an integral of the transformed theta series. -/
theorem EvenPeriodic.ray_vertical (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) (r : ℝ) :
    ray (theta g) (-1 / 2) (-3 / 2) (π / 2) r = exp (π / 4 * I) / (Real.sqrt 2 * N) * (-I * b) *
      ∫ y in Ioi (0 : ℝ), theta (PartialTheta.four N g) (I * (b * y) / (4 * N ^ 2)) *
        (1 + I * (r * b) * y) ^ ((-3 / 2 : ℝ) : ℂ) := by
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hπ := Real.pi_pos
  have h1 := ray_eq_s (theta g) (-3 / 2) (-3 / 2) (π / 2) 0 r
  rw [show (-3 / 2 + 1 - (0 : ℕ) : ℝ) = -1 / 2 by norm_num] at h1
  have he : exp (-(((π / 2 : ℝ) : ℂ) * I)) = -I := by
    rw [show -(((π / 2 : ℝ) : ℂ) * I) = -(π / 2 * I) by push_cast; ring, exp_neg,
      exp_pi_div_two_mul_I, inv_I]
  have h2 := integral_comp_mul_left_Ioi (fun s : ℝ => theta (PartialTheta.four N g)
    (I * s / (4 * N ^ 2)) * (1 + I * r * s) ^ ((-3 / 2 : ℝ) : ℂ)) 0 hbr
  rw [mul_zero] at h2
  have h3 : ∀ s ∈ Ioi (0 : ℝ), theta g (exp (zs (π / 2) s)) *
      exp ((((-3 / 2 : ℝ) : ℂ) + 2) * zs (π / 2) s) * (exp (-(((π / 2 : ℝ) : ℂ) * I)) *
        (exp (-(((π / 2 : ℝ) : ℂ) * I)) * s) ^ 0 * (1 - r * (exp (-(((π / 2 : ℝ) : ℂ) * I)) * s)) ^
          ((-3 / 2 : ℝ) : ℂ)) = exp (π / 4 * I) / (Real.sqrt 2 * N) * -I *
      (theta (PartialTheta.four N g) (I * s / (4 * N ^ 2)) *
        (1 + I * r * s) ^ ((-3 / 2 : ℝ) : ℂ)) := fun s hs => by
    have hs' : (0 : ℝ) < s := hs
    have him : (zs (π / 2) s).im = π / 2 := by simp [zs]
    rw [theta_flip h _ (by rw [him]; linarith) (by rw [him]; linarith), exp_invFlip h.pos, he,
      show (1 - r * (-I * s) : ℂ) = 1 + I * r * s by ring]
    have h4 : flipPoint N (exp (zs (π / 2) s)) = I * s / (4 * N ^ 2) := by
      have h5 := exp_neg_zs (β := π / 2) hs'
      rw [he] at h5
      rw [flipPoint, show (-1 / (4 * N ^ 2 * exp (zs (π / 2) s)) : ℂ) =
        -(exp (zs (π / 2) s))⁻¹ / (4 * N ^ 2) by
          rw [div_mul_eq_div_div_swap, neg_div, neg_div, neg_div, one_div], ← exp_neg, h5]
      ring
    rw [h4]; ring
  rw [h1, setIntegral_congr_fun measurableSet_Ioi h3, integral_const_mul]
  have h5 : ∀ y : ℝ, theta (PartialTheta.four N g) (I * (b * y : ℝ) / (4 * N ^ 2)) *
      (1 + I * r * (b * y : ℝ)) ^ ((-3 / 2 : ℝ) : ℂ) = theta (PartialTheta.four N g)
        (I * (b * y) / (4 * N ^ 2)) * (1 + I * (r * b) * y) ^ ((-3 / 2 : ℝ) : ℂ) := fun y => by
    push_cast; rw [show I * r * (b * y) = I * (r * b) * (y : ℂ) by ring]
  simp only [h5] at h2
  rw [h2, real_smul, ofReal_inv, ofReal_natCast]
  generalize (∫ s in Ioi (0 : ℝ), _ : ℂ) = J
  field_simp

end MathlibExt.PartialTheta
