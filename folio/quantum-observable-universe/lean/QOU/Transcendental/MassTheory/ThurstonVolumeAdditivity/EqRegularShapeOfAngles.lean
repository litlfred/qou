import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.RegularStrictMaxIdealSimplexVolume
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.BlochWignerLobExp

/-!
# The regular shape is determined by its angles

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof.

Archimedean step: T3 `eq_regularShape_of_angles`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- The shape `e^{iπ/3}` of the regular ideal tetrahedron. -/
noncomputable def regularShape : ℂ := exp (((Real.pi / 3 : ℝ) : ℂ) * I)

/-- A shape in the upper half plane with `arg z = π/3` and `arg 1/(1−z) = π/3` is regular. -/
lemma eq_regularShape_of_angles {z : ℂ} (hz : 0 < z.im) (h1 : tetAngle₁ z = Real.pi / 3)
    (h2 : tetAngle₂ z = Real.pi / 3) : z = regularShape := by
  have hsub : (1 - z).im < 0 := by simpa using hz
  have harg : arg (1 - z) = -(Real.pi / 3) := by
    have hne : arg (1 - z) ≠ Real.pi := fun h => by
      have := (arg_eq_pi_iff.1 h).2; linarith
    have := h2
    rw [tetAngle₂, one_div, arg_inv, if_neg hne] at this
    linarith
  have hz' : z = ‖z‖ * exp (((Real.pi / 3 : ℝ) : ℂ) * I) := by
    have h := (norm_mul_exp_arg_mul_I z).symm
    rwa [show arg z = Real.pi / 3 from h1] at h
  have hw : 1 - z = ‖1 - z‖ * exp (((-(Real.pi / 3) : ℝ) : ℂ) * I) := by
    have h := (norm_mul_exp_arg_mul_I (1 - z)).symm
    rwa [harg] at h
  have zre : z.re = ‖z‖ * (1 / 2) := by
    have := congrArg re hz'
    rwa [re_ofReal_mul, exp_ofReal_mul_I_re, Real.cos_pi_div_three] at this
  have zim : z.im = ‖z‖ * (√3 / 2) := by
    have := congrArg im hz'
    rwa [im_ofReal_mul, exp_ofReal_mul_I_im, Real.sin_pi_div_three] at this
  have wre : 1 - z.re = ‖1 - z‖ * (1 / 2) := by
    have := congrArg re hw
    rwa [re_ofReal_mul, exp_ofReal_mul_I_re, Real.cos_neg, Real.cos_pi_div_three, sub_re,
      one_re] at this
  have wim : z.im = ‖1 - z‖ * (√3 / 2) := by
    have := congrArg im hw
    rw [im_ofReal_mul, exp_ofReal_mul_I_im, Real.sin_neg, Real.sin_pi_div_three, sub_im,
      one_im] at this
    linarith
  have h3 : (0 : ℝ) < √3 := Real.sqrt_pos.2 (by norm_num)
  have hnorm : ‖z‖ = 1 := by
    have : ‖z‖ = ‖1 - z‖ := by
      have := zim.symm.trans wim
      nlinarith
    linarith
  rw [hz', hnorm, ofReal_one, one_mul, regularShape]

end QOU.Archimedean.ThurstonVolumeAdditivity
