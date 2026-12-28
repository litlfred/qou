import QOU.Transcendental.MathlibExt.PowerStateIntegral.RegJet
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricModular.EulerCubeInversion

/-!
# The leading coefficients at the pole, for `b` and `i/b`

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 pole_constant
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)
open MathlibExt.QPochhammerTheta (qPochInf)

/-- The cubes of the leading coefficients at the pole differ by a Gaussian. -/
theorem pole_constant {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) :
    regExtension (I / b) 0 ^ 3 = -(e (-((b - b⁻¹) ^ 2 / 4)) * regExtension b 0 ^ 3) := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have bb : 0 < normSq b := normSq_pos.2 b0
  have cr : 0 < (I / b).re := by
    rw [div_re]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, zero_add]; positivity
  have ci : 0 < (I / b).im := by
    rw [div_im]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, sub_zero]; positivity
  have c2 : (I / b) ^ 2 = -1 / b ^ 2 := by rw [div_pow, I_sq]
  have c2' : -1 / (I / b) ^ 2 = b ^ 2 := by rw [c2]; field_simp
  have h1 : ‖e (-1 / b ^ 2)‖ < 1 := by
    have : dualNome b = e (-1 / b ^ 2) := by unfold dualNome e; congr 1; field_simp
    exact this ▸ norm_dualNome_lt_one hb hi
  have hq : ‖e (b ^ 2)‖ < 1 := by
    have : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
    exact this ▸ norm_nome_lt_one hb hi
  have hτ : 0 < (b ^ 2).im := by rw [sq, mul_im]; nlinarith [mul_pos hb hi]
  obtain ⟨-, r, -⟩ := regExtension_jet hb hi
  obtain ⟨-, r', -⟩ := regExtension_jet cr ci
  rw [c2', c2] at r'
  have hP : qPochInf (e (b ^ 2)) (e (b ^ 2)) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero hq hq
  have hP' : qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) ≠ 0 := MathlibExt.QEulerSeries.pochInf_ne_zero h1 h1
  have E := QOU.QCalculus.GaroufalidisWheelerHypergeometric.euler_cube_S hτ
  have sq2 : ((-I * b ^ 2) ^ (1 / 2 : ℂ)) ^ 2 = -I * b ^ 2 := by
    have := Complex.cpow_nat_inv_pow (-I * b ^ 2) two_ne_zero
    simpa using this
  have gs : e (((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2)) ^ 2 * e (-((b - b⁻¹) ^ 2 / 4)) = 1 := by
    rw [sq, ← e_add, ← e_add]
    have : ((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2) + ((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2) + -((b - b⁻¹) ^ 2 / 4) = 0 := by
      field_simp; ring
    rw [this]; unfold e; simp
  rw [r, r']
  generalize qPochInf (e (b ^ 2)) (e (b ^ 2)) = P at *
  generalize qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) = P' at *
  generalize e (-((b - b⁻¹) ^ 2 / 4)) = g at *
  generalize e (((b ^ 2 - 1) / 2) ^ 2 / (2 * b ^ 2)) = f at *
  generalize (-I * b ^ 2) ^ (1 / 2 : ℂ) = s at *
  have p6 : P' ^ 6 * g = -I * b ^ 6 * P ^ 6 := by
    calc P' ^ 6 * g = (P' ^ 3) ^ 2 * g := by ring
      _ = b ^ 4 * s ^ 2 * P ^ 6 * (f ^ 2 * g) := by rw [E]; ring
      _ = _ := by rw [gs, sq2]; ring
  have k0 := two_pi_I_ne_zero
  generalize (2 * Real.pi * I : ℂ) = K at *
  have i3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
  field_simp
  rw [i3]
  linear_combination I * p6 - b ^ 6 * P ^ 6 * I_sq

end QOU.QCalculus.FiveTwoConnection
