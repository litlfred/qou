import QOU.Transcendental.QCalculus.FiveTwoConnection.ConnectionValueMinus
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2ResFunEq
import QOU.Transcendental.QCalculus.FiveTwoConnection.PoleConstant

/-!
# The connection formula for the sums of residues, with the two knots exchanged

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 residue_connection_minus
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev ArrayThree
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)
open QCalculus.FiveTwoStokesQSeries (stokesMinus)

/-- **The connection formula with `5₂` and its mirror image exchanged**, for the sums of residues and all `b` with
`Re b, Im b > 0`. -/
theorem residue_connection_minus {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) : ∃ s : Mat3 ℂ,
    HasValue (e (-1 / b ^ 2)) (stokesMinus ℤ) s ∧
    -coef2 (resFun 2 1 (I / b) (I / b)) + 3 * coef2 (resFun 2 1 (I / b) 0) =
      e (-((b - b⁻¹) ^ 2 / 4)) * (-s.a10 * coef2 (resFun 1 2 b (-b⁻¹)) -
        (s.a00 + s.a10) * coef2 (resFun 1 2 b 0) + s.a20 * coef2 (resFun 1 2 b b⁻¹)) ∧
    -coef2 (resFun 2 1 (I / b) 0) = e (-((b - b⁻¹) ^ 2 / 4)) * (-s.a11 * coef2 (resFun 1 2 b (-b⁻¹)) -
        (s.a01 + s.a11) * coef2 (resFun 1 2 b 0) + s.a21 * coef2 (resFun 1 2 b b⁻¹)) ∧
    coef2 (resFun 2 1 (I / b) (-(I / b))) = e (-((b - b⁻¹) ^ 2 / 4)) * (-s.a12 * coef2 (resFun 1 2 b (-b⁻¹)) -
        (s.a02 + s.a12) * coef2 (resFun 1 2 b 0) + s.a22 * coef2 (resFun 1 2 b b⁻¹)) := by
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
  have h0 : e (-1 / b ^ 2) ≠ 0 := by unfold e; exact exp_ne_zero _
  obtain ⟨s, H, M⟩ := connection_value_minus h0 h1
  refine ⟨s, H, ?_⟩
  have x0 : e 0 = 1 := by unfold e; simp
  have x1 : e 1 = 1 := by unfold e; rw [mul_one, exp_two_pi_mul_I]
  have xm : e (-1) = 1 := by unfold e; rw [mul_neg_one, exp_neg, exp_two_pi_mul_I, inv_one]
  have ym : e (1 / b ^ 2) = (e (-1 / b ^ 2))⁻¹ := by unfold e; rw [← exp_neg]; congr 1; ring
  have F := fun c => coef2_resFun_eq (A := 1) (D := 2) rfl one_ne_zero two_ne_zero hb hi c 0
  have G := fun d => coef2_resFun_eq (A := 2) (D := 1) rfl two_ne_zero one_ne_zero cr ci 0 d
  have Fm := F (-1)
  have F0 := F 0
  have F1 := F 1
  have Gm := G (-1)
  have G0 := G 0
  have G1 := G 1
  rw [show -1 * b⁻¹ - 0 * b = -b⁻¹ by ring, show 0 * b ^ 2 - -1 = (1 : ℂ) by ring, x1,
    show 0 - -1 / b ^ 2 = 1 / b ^ 2 by ring, ym] at Fm
  rw [show 0 * b⁻¹ - 0 * b = 0 by ring, show 0 * b ^ 2 - 0 = (0 : ℂ) by ring, x0,
    show 0 - 0 / b ^ 2 = 0 by ring, x0] at F0
  rw [show 1 * b⁻¹ - 0 * b = b⁻¹ by ring, show 0 * b ^ 2 - 1 = (-1 : ℂ) by ring, xm,
    show 0 - 1 / b ^ 2 = -1 / b ^ 2 by ring] at F1
  rw [c2', c2, show 0 * (I / b)⁻¹ - -1 * (I / b) = I / b by ring, show -1 * (-1 / b ^ 2) - 0 = 1 / b ^ 2 by ring, ym,
    zero_div, sub_zero, xm] at Gm
  rw [c2', c2, show 0 * (I / b)⁻¹ - 0 * (I / b) = 0 by ring, show 0 * (-1 / b ^ 2) - 0 = 0 by ring, x0,
    zero_div, sub_zero, x0] at G0
  rw [c2', c2, show 0 * (I / b)⁻¹ - 1 * (I / b) = -(I / b) by ring, show 1 * (-1 / b ^ 2) - 0 = -1 / b ^ 2 by ring,
    zero_div, sub_zero, x1] at G1
  rw [Fm, F0, F1, Gm, G0, G1, pole_constant hb hi, inv_div]
  have m := fun f : Mat3 ℂ → ℂ => congrArg f M
  have m00 := m Mat3.a00
  have m01 := m Mat3.a01
  have m02 := m Mat3.a02
  have m10 := m Mat3.a10
  have m11 := m Mat3.a11
  have m12 := m Mat3.a12
  have m20 := m Mat3.a20
  have m21 := m Mat3.a21
  have m22 := m Mat3.a22
  simp only [Mat3.mul, Mat3.tr, serMinus] at m00 m01 m02 m10 m11 m12 m20 m21 m22
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -((2 * Real.pi * I) ^ 2 * (e (-((b - b⁻¹) ^ 2 / 4)) * regExtension b 0 ^ 3) / 2) *
      (b ^ 2 * serTwo 2 0 (e (b ^ 2)) 1 * m00 - 2 * serOne 2 0 (e (b ^ 2)) 1 * m01 +
        (b ^ 2)⁻¹ * jetZero 2 (e (b ^ 2)) 1 * m02)
  · linear_combination -((2 * Real.pi * I) ^ 2 * (e (-((b - b⁻¹) ^ 2 / 4)) * regExtension b 0 ^ 3) / 2) *
      (b ^ 2 * serTwo 2 0 (e (b ^ 2)) 1 * m10 - 2 * serOne 2 0 (e (b ^ 2)) 1 * m11 +
        (b ^ 2)⁻¹ * jetZero 2 (e (b ^ 2)) 1 * m12)
  · linear_combination -((2 * Real.pi * I) ^ 2 * (e (-((b - b⁻¹) ^ 2 / 4)) * regExtension b 0 ^ 3) / 2) *
      (b ^ 2 * serTwo 2 0 (e (b ^ 2)) 1 * m20 - 2 * serOne 2 0 (e (b ^ 2)) 1 * m21 +
        (b ^ 2)⁻¹ * jetZero 2 (e (b ^ 2)) 1 * m22)

end QOU.QCalculus.FiveTwoConnection
