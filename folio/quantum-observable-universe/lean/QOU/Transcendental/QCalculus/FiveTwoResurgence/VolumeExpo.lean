import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs
import QOU.Transcendental.MathlibExt.StateHeight.HeightDilog
import QOU.Transcendental.MathlibExt.StateHeight.LogOneAddExp
import QOU.Transcendental.MassTheory.BlochWignerSymmetry
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochDOfImNeZero
import QOU.Transcendental.MassTheory.VolumeTriple.VolFiveTwoBlochEqVol

/-!
# The volume in the exponent

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 expo_volume
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.MathlibExt (cLiTwoExt) in
open Complex.StateHeight QOU.Archimedean.FiveTermProof in
/-- **The exponent at the complex saddle point gives the volume of the knot complement:** `−2 Re e₀ = Vol(S³ ∖ 5₂)/π`. Here the volume is
three times the Bloch–Wigner function at `1/ξ`, `ξ = 1 + e^{πiz}`, a root of `X³ − X² + 1` in the upper half plane. -/
theorem expo_volume {z : ℂ} {p c : ℝ} (h : IsCrit z p c) : -(2 * (expo z).re) = QOU.Knot.FiveTwoVolume.VOL_5_2 / Real.pi := by
  have pi := Real.pi_pos
  have hz : |z.re| < 1 := abs_lt.2 ⟨by linarith [h.re1], by linarith [h.re2]⟩
  obtain ⟨X, hX⟩ : ∃ X, X = exp (Real.pi * I * z) := ⟨_, rfl⟩
  have re : (Real.pi * I * z : ℂ).re = -(Real.pi * z.im) := by simp
  have im : (Real.pi * I * z : ℂ).im = Real.pi * z.re := by simp
  have Xi : X.im < 0 := by
    rw [hX, exp_im, im]
    refine mul_neg_of_pos_of_neg (Real.exp_pos _) (Real.sin_neg_of_neg_of_neg_pi_lt ?_ ?_) <;> nlinarith [h.re1, h.re2]
  have X1 : 1 + X ≠ 0 := fun e => by
    have := congrArg Complex.im e; simp at this; linarith
  -- the critical equation
  have lg : log (1 + X) = Real.pi * I * z / 3 := by
    have cr := h.crit
    have l := log_one_add_exp hz
    rw [actionDer] at cr
    push_cast at cr
    rw [hX]; linear_combination 2 / 3 * cr + l
  have cub : (1 + X) ^ 3 = X := by
    calc (1 + X) ^ 3 = exp (((3 : ℕ) : ℂ) * log (1 + X)) := by rw [exp_nat_mul, exp_log X1]
      _ = X := by rw [lg, hX]; congr 1; push_cast; ring
  have ar : arg (1 + X) = Real.pi * z.re / 3 := by
    rw [← log_im, lg, show (Real.pi * I * z / 3 : ℂ) = Real.pi * I * z / (3 : ℝ) by push_cast; rfl, div_ofReal_im, im]
  have nX : Real.log ‖X‖ = -(Real.pi * z.im) := by rw [hX, norm_exp, re, Real.log_exp]
  -- the volume
  have y0 : 0 < ((1 + X)⁻¹).im := by
    rw [inv_im]; exact div_pos (by simp; linarith) (normSq_pos.2 X1)
  have rt : QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic (1 + X)⁻¹ = 0 := by
    rw [QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic]; field_simp; linear_combination cub
  have V := QOU.Transcendental.VolumeTriple.volFiveTwoBloch_eq_vol.symm.trans (QOU.Transcendental.VolumeTriple.volFiveTwoBloch_eq rt y0)
  have cyc := QOU.Archimedean.BlochWigner_lob_mobius_cycle (1 + X)⁻¹ (inv_ne_zero X1) (fun e => by rw [e] at y0; simp at y0)
  rw [one_div, inv_inv, show 1 - (1 + X) = -X by ring] at cyc
  have nXi : 0 < (-X).im := by simpa using Xi
  rw [← cyc, ← blochD_eq_lob nXi, blochD_of_im_ne_zero nXi.ne', DNZ, norm_neg, nX, sub_neg_eq_add, ar] at V
  rw [V]
  -- the exponent
  have e : expo z = ((-(Real.pi / 4) : ℝ) : ℂ) * (I * z ^ 2) + ((3 / (2 * Real.pi) : ℝ) : ℂ) * (I * cLiTwoExt (-X)) := by
    rw [expo, action, height_dilog hz, ← hX]; push_cast; field_simp; ring
  rw [e, add_re, re_ofReal_mul, re_ofReal_mul, I_mul_re, I_mul_re, show (z ^ 2).im = 2 * z.re * z.im by rw [sq, mul_im]; ring]
  field_simp; ring

end QOU.QCalculus.FiveTwoResurgence
