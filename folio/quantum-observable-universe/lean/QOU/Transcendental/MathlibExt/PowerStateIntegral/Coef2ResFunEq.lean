import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowNumerJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.EisensteinS
import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerJet
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Comp

/-!
# The sum of the residues as a bilinear expression

One step of `PowerStateIntegral.lean`.

The Taylor coefficients of the factors and the transformation of the Eisenstein series of weight two.

Archimedean step: T3 coef2_resFun_eq
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)

/-- **The bilinear formula.** -/
theorem coef2_resFun_eq {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im)
    (c d : ℂ) : coef2 (resFun A D b (c * b⁻¹ - d * b)) = (2 * Real.pi * I) ^ 2 * regExtension b 0 ^ 3 / 2 *
      (b ^ 2 * serTwo D d (e (b ^ 2)) (e (d * b ^ 2 - c)) * jetZero A (e (-1 / b ^ 2)) (e (d - c / b ^ 2)) -
        2 * serOne D d (e (b ^ 2)) (e (d * b ^ 2 - c)) * serOne A c (e (-1 / b ^ 2)) (e (d - c / b ^ 2)) +
        (b ^ 2)⁻¹ * jetZero D (e (b ^ 2)) (e (d * b ^ 2 - c)) * serTwo A c (e (-1 / b ^ 2)) (e (d - c / b ^ 2))) := by
  have b0 : b ≠ 0 := by rintro rfl; simp at hb
  have hq : ‖e (b ^ 2)‖ < 1 := by
    have : nome b = e (b ^ 2) := by unfold nome e; rw [sq]
    exact this ▸ norm_nome_lt_one hb hi
  have hq' : ‖e (-1 / b ^ 2)‖ < 1 := by
    have : dualNome b = e (-1 / b ^ 2) := by unfold dualNome e; congr 1; field_simp
    exact this ▸ norm_dualNome_lt_one hb hi
  have hτ : 0 < (b ^ 2).im := by rw [sq, mul_im]; nlinarith [mul_pos hb hi]
  have E := eisenstein_S hτ
  obtain ⟨ra, -, -, r1, r2⟩ := regExtension_jet hb hi
  obtain ⟨n1, n2, n3, n4⟩ := powNumer_jet (A := A) (D := D) hAD ra (c * b⁻¹ - d * b) (r1.trans (mul_assoc _ _ _))
    (r₂ := (2 * Real.pi * I) ^ 2 * ((b * lamOneInf (e (b ^ 2)) - b⁻¹ * lamOneInf (e (-1 / b ^ 2)) - b / 2) ^ 2 +
        (b ^ 2 * lamTwoInf (e (b ^ 2)) - b⁻¹ ^ 2 * lamTwoInf (e (-1 / b ^ 2)) - b ^ 2 / 12)) / 2)
    (r2.trans (by ring))
  obtain ⟨u, -, J⟩ := resSer_jet hD hq ‖e (d * b ^ 2 - c)‖
  obtain ⟨u', -, J'⟩ := resSer_jet hA hq' ‖e (d - c / b ^ 2)‖
  obtain ⟨a1, a2, a3, a4, -⟩ := J _ (e (d * b ^ 2 - c)) le_rfl le_rfl
  obtain ⟨a1', a2', a3', a4', -⟩ := J' _ (e (d - c / b ^ 2)) le_rfl le_rfl
  obtain ⟨s1, s2, s3⟩ := coef2_comp_mul (-(2 * Real.pi * I * b)) a1
  obtain ⟨s1', s2', s3'⟩ := coef2_comp_mul (2 * Real.pi * I * b⁻¹) a1'
  have F : resFun A D b (c * b⁻¹ - d * b) = fun s => powNumer A D b (c * b⁻¹ - d * b) s *
      resSer D (e (b ^ 2)) (e (d * b ^ 2 - c)) (exp (-(2 * Real.pi * I * b) * s)) *
        resSer A (e (-1 / b ^ 2)) (e (d - c / b ^ 2)) (exp (2 * Real.pi * I * b⁻¹ * s)) := funext fun s => by
    rw [resFun, show -((c * b⁻¹ - d * b) * b) = d * b ^ 2 - c by field_simp; ring, show -((c * b⁻¹ - d * b) * b⁻¹) = d - c / b ^ 2 by field_simp; ring,
      show e (-(s * b)) = exp (-(2 * Real.pi * I * b) * s) by unfold e; congr 1; ring,
      show e (s * b⁻¹) = exp (2 * Real.pi * I * b⁻¹ * s) by unfold e; congr 1; ring]
  rw [F, coef2_mul (n1.fun_mul s1) s1', coef2_mul n1 s1, deriv_fun_mul n1.differentiableAt s1.differentiableAt,
    s2, s2', s3, s3', a3, a3', a4, a4', n2, n3, n4]
  simp only [mul_zero, exp_zero, a2, a2']
  have hA' : (A : ℂ) = 3 - D := by
    have : (A : ℂ) + D = 3 := by exact_mod_cast hAD
    linear_combination this
  unfold serTwo serOne serShift
  rw [hA']
  generalize lamOneInf (e (b ^ 2)) = L1 at *
  generalize lamTwoInf (e (b ^ 2)) = L2 at *
  generalize lamOneInf (e (-1 / b ^ 2)) = M1 at *
  generalize lamTwoInf (e (-1 / b ^ 2)) = M2 at *
  generalize jetZero A _ _ = u0
  generalize jetOne A _ _ = u1
  generalize jetTwo A _ _ = u2
  generalize jetZero D _ _ = v0
  generalize jetOne D _ _ = v1
  generalize jetTwo D _ _ = v2
  generalize regExtension b 0 = R
  have p0 : (Real.pi : ℂ) * I ≠ 0 := mul_ne_zero (ofReal_ne_zero.2 Real.pi_ne_zero) I_ne_zero
  rw [show (2 * Real.pi * I : ℂ) = 2 * (Real.pi * I) by ring]
  generalize (Real.pi : ℂ) * I = K at *
  have E' : K * (1 - 24 * M2) = K * b ^ 4 * (1 - 24 * L2) + 6 * b ^ 2 := by
    field_simp at E
    linear_combination E
  field_simp
  linear_combination 4 * (3 - D) * R ^ 3 * u0 * v0 * E'

end Complex.Faddeev
