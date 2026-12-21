import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.LogNormIExp
import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ
import QOU.Core.TwistFillingQr
import QOU.Core.ImaginaryUnitZpow
import QOU.Core.TwistFillingNZAlgebra
import QOU.Core.FillingContraction
import QOU.Transcendental.BraidKnotOctonion.KummerRadial
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingVolume.CurveVolumeEqTwistVolume
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.CrossingBoundOfVolLe
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `TwistFillingNZ`, step 6 of 14: `hasDerivAt_Vx_ray`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingNZ.lean`, which holds step 1.

Archimedean step: T3 hasDerivAt_Vx_ray
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- **Schläfli-type identity on the ray.** For `|x| ≤ 1/4` and `t ∈ [0, 1]`,
`d/dt V(t x) = 2(Im x · Re ℓ(t x) − t Re x · Re(x · sech(t x)))`. -/
theorem hasDerivAt_Vx_ray {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    HasDerivAt (fun s : ℝ => Vx ((s : ℂ) * x))
      (2 * (x.im * (ell ((t : ℂ) * x)).re - t * x.re * (x * sch ((t : ℂ) * x)).re)) t := by
  set y : ℂ := (t : ℂ) * x with hy_def
  have hty := norm_ofReal_mul_le ht x
  have hyim : |y.im| < Real.pi / 2 := im_abs_lt_of_norm_le (hty.trans hx)
  have hre := exp_re_pos hyim
  set w : ℂ := I * exp y with hw
  have hγ : HasDerivAt (fun s : ℝ => I * exp ((s : ℂ) * x)) (w * x) t := by
    have h := (((hasDerivAt_id (t : ℂ)).mul_const x).cexp).const_mul I
    have := h.comp_ofReal
    simpa [hw, hy_def, mul_assoc] using this
  have hγ1 : HasDerivAt (fun s : ℝ => 1 + I * exp ((s : ℂ) * x)) (w * x) t := by
    simpa using hγ.const_add 1
  have him2 : 0 < (I * exp ((t : ℂ) * x)).im := by rw [im_I_exp]; exact hre
  have him1 : 0 < (1 + I * exp ((t : ℂ) * x)).im := by simpa using him2
  have hD1 := hasDerivAt_D_comp hγ1 him1
  have hD2 := hasDerivAt_D_comp hγ him2
  have hsum := (hD1.const_mul 2).add (hD2.const_mul 2)
  have hV : (fun s : ℝ => Vx ((s : ℂ) * x)) = fun s : ℝ =>
      2 * BlochWigner_lob (1 + I * exp ((s : ℂ) * x)) + 2 * BlochWigner_lob (I * exp ((s : ℂ) * x)) := by
    funext s; rfl
  rw [hV]
  convert hsum using 1
  -- algebra
  have him2' : 0 < w.im := him2
  have hw0 : w ≠ 0 := by
    intro h; rw [h] at him2'; simp at him2'
  have h1w : (1 : ℂ) + w ≠ 0 := one_add_I_exp_ne hyim
  have hw1 : w - 1 ≠ 0 := by
    intro h; have := one_sub_I_exp_ne hyim; apply this; linear_combination -h
  rw [← hy_def, ← hw]
  have e1 : w * x / (1 + w - 1) = x := by
    rw [show (1 : ℂ) + w - 1 = w by ring]; exact mul_div_cancel_left₀ x hw0
  have e2 : w * x / w = x := by field_simp
  have e3 : ‖1 - (1 + w)‖ = ‖w‖ := by rw [show (1 : ℂ) - (1 + w) = -w by ring, norm_neg]
  rw [e1, e2, e3]
  have hlw : Real.log ‖w‖ = t * x.re := by
    rw [hw, log_norm_I_exp, hy_def]; simp
  have hrel := re_ell y hyim
  have hid := w_div_identity hyim
  rw [← hw] at hid hrel
  have key : (w * x / (w - 1)).im - (w * x / (1 + w)).im = -(x * sch y).re := by
    have : w * x / (w - 1) - w * x / (1 + w) = x * -(I * sch y) := by
      rw [← hid]; field_simp
    have h' := congrArg Complex.im this
    rw [Complex.sub_im] at h'
    rw [h']
    simp [Complex.mul_im, Complex.mul_re]
    ring
  rw [hlw, hrel]
  have : Real.log ‖1 + w‖ * x.im - t * x.re * (w * x / (1 + w)).im
      + (t * x.re * (w * x / (w - 1)).im - Real.log ‖1 - w‖ * x.im)
      = x.im * (Real.log ‖1 + w‖ - Real.log ‖1 - w‖) - t * x.re * (x * sch y).re := by
    have := key
    linear_combination t * x.re * this
  linear_combination -2 * this

end QOU.Transcendental.TwistFillingNZ
