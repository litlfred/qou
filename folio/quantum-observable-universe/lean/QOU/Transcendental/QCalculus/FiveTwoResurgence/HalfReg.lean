import QOU.Transcendental.QCalculus.FiveTwoResurgence.HalfRules
import QOU.Transcendental.QCalculus.FiveTwoConnection.PoleConstant
import QOU.Transcendental.MathlibExt.PowerStateIntegral.RegJet

/-!
# The factor in front of the bilinear formula

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 half_reg
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.QCalculus.GaroufalidisWheelerSlash in
open MathlibExt.QPochhammerTheta (qPochInf) in
/-- **The factor in front of the bilinear formula has a constant absolute value**, by the modular relation of `η⁶`. -/
theorem half_reg {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) : ‖half b * regExtension b 0 ^ 3‖ = ((2 * Real.pi) ^ 3)⁻¹ := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have pi := Real.pi_pos
  have alg : ∀ x x' u u' g p : ℝ, 0 ≤ x → 0 ≤ u → 0 < p → x * x' = ((2 * p) ^ 2)⁻¹ → x' ^ 3 = g * x ^ 3 → u' * g = u →
      u' * u = 1 → u * x ^ 3 = ((2 * p) ^ 3)⁻¹ := by
    intro x x' u u' g p x0 u0 p0 n1 n2 n4 h3
    refine (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 ?_
    have e2 : g = u ^ 2 := by linear_combination u * n4 - g * h3
    calc (u * x ^ 3) ^ 2 = x ^ 3 * (u ^ 2 * x ^ 3) := by ring
      _ = (x * x') ^ 3 := by rw [← e2, ← n2]; ring
      _ = _ := by rw [n1, ← inv_pow, ← inv_pow]; ring
  have bb : 0 < normSq b := normSq_pos.2 b0
  have cr : 0 < (I / b).re := by
    rw [div_re]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, zero_add]; positivity
  have ci : 0 < (I / b).im := by
    rw [div_im]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, sub_zero]; positivity
  have c2 : (I / b) ^ 2 = -1 / b ^ 2 := by rw [div_pow, I_sq]
  have c2' : -1 / (I / b) ^ 2 = b ^ 2 := by rw [c2]; field_simp
  obtain ⟨-, r, nz, -⟩ := regExtension_jet hb hi
  obtain ⟨-, r', nz', -⟩ := regExtension_jet cr ci
  rw [c2', c2] at r'
  have pc := FiveTwoConnection.pole_constant hb hi
  obtain ⟨-, -, -, h4⟩ := half_rules b0
  have h3 : ‖half (-(I * b))‖ * ‖half b‖ = 1 := by
    have i2 : (-(I * b))⁻¹ = I * b⁻¹ := by rw [inv_neg, mul_inv, inv_I]; ring
    have k : half (-(I * b)) * half b = exp ((-(3 * Real.pi / 2) : ℝ) * I) := by
      rw [half, half, ← exp_add, i2]; congr 1; push_cast
      linear_combination (-(Real.pi * I / 4) * (b ^ 2 + b⁻¹ ^ 2)) * I_sq
    rw [← norm_mul, k, norm_exp_ofReal_mul_I]
  -- the product of the two constants
  have pr : regExtension b 0 * regExtension (I / b) 0 = ((2 * (Real.pi : ℂ)) ^ 2)⁻¹ * I := by
    generalize qPochInf (e (b ^ 2)) (e (b ^ 2)) = P at *
    generalize qPochInf (e (-1 / b ^ 2)) (e (-1 / b ^ 2)) = P' at *
    have hP : P ≠ 0 := by rintro rfl; rw [r'] at nz'; simp at nz'
    have hP' : P' ≠ 0 := by rintro rfl; rw [r] at nz; simp at nz
    have pi' : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
    rw [r, r']
    field_simp
    rw [I_pow_four]
  have n1 : ‖regExtension b 0‖ * ‖regExtension (I / b) 0‖ = ((2 * Real.pi) ^ 2)⁻¹ := by
    rw [← norm_mul, pr, norm_mul, norm_I, mul_one, norm_inv, norm_pow, norm_mul, Complex.norm_ofNat, norm_real,
      Real.norm_of_nonneg pi.le]
  have n2 := congrArg norm pc
  have n4 := congrArg norm h4
  rw [norm_neg, norm_mul, norm_pow, norm_pow] at n2
  rw [norm_neg, norm_mul] at n4
  rw [norm_mul, norm_pow]
  exact alg _ _ _ _ _ _ (norm_nonneg _) (norm_nonneg _) pi n1 n2 n4 h3

end QOU.QCalculus.FiveTwoResurgence
