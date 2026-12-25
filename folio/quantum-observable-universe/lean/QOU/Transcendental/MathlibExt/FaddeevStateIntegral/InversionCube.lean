import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateIntegral.InversionProducts

/-!
# `FaddeevStateIntegral`, step 2 of 4: `inversion_cube`

One archimedean step per module; the overview is in `FaddeevStateIntegral.lean`.

Archimedean step: T2 inversion_cube
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf qPochInf_eq_mul_shift jacobiTheta)
open MathlibExt.JacobiTripleProductAnalytic (jacobiTripleProduct)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerFigureEight (th th_S)


variable {b w : ℂ}

/-- The cube of the inversion relation, for `Im b > 0`. -/
theorem inversion_cube (hb : 0 < b.re) (hi : 0 < b.im) (h1 : ‖e (b * w)‖ < 1)
    (h2 : ‖e (b * (b + b⁻¹ - w))‖ < 1) :
    (extension b w * extension b (b + b⁻¹ - w)) ^ 3 = gauss b w ^ 3 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hτ : 0 < (b ^ 2).im := by rw [sq, mul_im]; nlinarith [mul_pos hb hi]
  have hq : ‖e (b ^ 2)‖ < 1 := by
    have := norm_nome_lt_one hb hi; unfold nome at this; unfold e; rwa [sq]
  have hP : qPochInf (e (b ^ 2)) (e (b ^ 2)) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
  have hE := QOU.QCalculus.GaroufalidisWheelerHypergeometric.euler_cube_S hτ
  have h := congrArg (· ^ 3) (inversion_products hb hi h1 h2)
  simp only [mul_pow] at h
  rw [hE] at h
  have hr : ((-I * b ^ 2) ^ (1 / 2 : ℂ)) ^ 2 = -I * b ^ 2 := by
    rw [← cpow_nat_mul]; simp
  have hr0 : (-I * b ^ 2) ^ (1 / 2 : ℂ) ≠ 0 := by simp [cpow_eq_zero_iff, hb0]
  have hD := pow_ne_zero 3 hP
  have ei : ∀ x, e (-x) = (e x)⁻¹ := fun x =>
    eq_inv_of_mul_eq_one_left (by rw [← e_add, neg_add_cancel]; simp [e])
  have hG : gauss b w ^ 3 * e (((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2)) =
      I * (e (b * w))⁻¹ ^ 3 * e ((b * w + (b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2)) ^ 3 := by
    rw [← ei]
    have hI : I = exp (Real.pi / 2 * I) := exp_pi_div_two_mul_I.symm
    conv_rhs => rw [hI]
    unfold gauss e
    rw [← exp_nat_mul, ← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add, ← exp_add]
    refine exp_eq_exp_iff_exists_int.2 ⟨1, ?_⟩
    push_cast; field_simp; ring
  have hEne := e_ne_zero (((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2))
  refine mul_right_cancel₀ hEne (Eq.trans ?_ hG.symm)
  refine mul_right_cancel₀ (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hb0) hr0) hD) ?_
  rw [mul_pow]
  linear_combination h + (-(e (b * w))⁻¹ ^ 3 * (-I * b ^ 2) ^ (1 / 2 : ℂ) *
    e ((b * w + (b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2)) ^ 3 * qPochInf (e (b ^ 2)) (e (b ^ 2)) ^ 3) * hr

end Complex.Faddeev
