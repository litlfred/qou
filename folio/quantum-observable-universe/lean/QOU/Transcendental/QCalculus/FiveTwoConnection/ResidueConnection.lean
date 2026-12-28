import QOU.Transcendental.QCalculus.FiveTwoConnection.ColumnValue
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2ResFunEq
import QOU.Transcendental.QCalculus.FiveTwoConnection.PoleConstant

/-!
# The connection formula for the sums of residues

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 residue_connection
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- **The connection formula**, for the sums of residues and all `b` with `Re b, Im b > 0`. -/
theorem residue_connection {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) : ∃ s₁ s₂ s₃ : ℂ,
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a00 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₁ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a10 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₂ ∧
    HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a20 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₃ ∧
    coef2 (resFun 1 2 (I / b) 0) = e (-((b - b⁻¹) ^ 2 / 4)) *
      (-s₃ * coef2 (resFun 2 1 b (-b⁻¹)) + (s₂ - 3 * s₁) * coef2 (resFun 2 1 b 0) + s₁ * coef2 (resFun 2 1 b b⁻¹)) := by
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
  have h0 : e (-1 / b ^ 2) ≠ 0 := by unfold e; exact exp_ne_zero _
  obtain ⟨s₁, s₂, s₃, H1, H2, H3, E0, E1, E2⟩ := column_value h0 h1
  refine ⟨s₁, s₂, s₃, H1, H2, H3, ?_⟩
  have F := fun c => coef2_resFun_eq (A := 2) (D := 1) rfl two_ne_zero one_ne_zero hb hi c
  have Fm := F (-1)
  have F0 := F 0
  have F1 := F 1
  have G := coef2_resFun_eq (A := 1) (D := 2) rfl one_ne_zero two_ne_zero cr ci 0
  have x1 : e (-1) = 1 := by unfold e; rw [mul_neg_one, exp_neg, exp_two_pi_mul_I, inv_one]
  have x1' : e (- -1) = 1 := by unfold e; rw [neg_neg, mul_one, exp_two_pi_mul_I]
  have x0 : e (-0) = 1 := by unfold e; simp
  have ym : e (-(-1 / b ^ 2)) = (e (-1 / b ^ 2))⁻¹ := by unfold e; rw [mul_neg, exp_neg]
  have y1 : e (-(1 / b ^ 2)) = e (-1 / b ^ 2) := by congr 1; ring
  rw [x1', ym, neg_one_mul] at Fm
  rw [x0, zero_div, x0, zero_mul] at F0
  rw [x1, y1, one_mul] at F1
  rw [c2', x0, zero_div, x0, zero_mul, c2] at G
  rw [Fm, F0, F1, G]
  rw [pole_constant hb hi, inv_div]
  linear_combination -((2 * Real.pi * I) ^ 2 * (e (-((b - b⁻¹) ^ 2 / 4)) * regExtension b 0 ^ 3) / 2) *
    (b ^ 2 * serTwo 1 0 (e (b ^ 2)) 1 * E0 - 2 * serOne 1 0 (e (b ^ 2)) 1 * E1 +
      (b ^ 2)⁻¹ * jetZero 1 (e (b ^ 2)) 1 * E2)

end QOU.QCalculus.FiveTwoConnection
