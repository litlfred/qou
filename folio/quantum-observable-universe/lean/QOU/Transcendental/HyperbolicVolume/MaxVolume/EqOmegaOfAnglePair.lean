import QOU.Transcendental.HyperbolicVolume.MaxVolume.AbsBlochDLe

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `eq_ω_of_anglePair`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `eq_ω_of_anglePair`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- In the upper half plane, the two dihedral angles `π/3, π/3` force the shape `ωReg`. -/
theorem eq_ω_of_anglePair {z : ℂ} (hz : 0 < z.im) (ha : anglePair z = (π / 3, π / 3)) :
    z = ωReg := by
  simp only [anglePair, tetAngle₁, tetAngle₂, Prod.mk.injEq] at ha
  obtain ⟨h1, h2⟩ := ha
  obtain ⟨hw, -⟩ := tet_im_pos z hz
  set w := 1 / (1 - z) with hwdef
  have hw0 : w ≠ 0 := by intro h; rw [h, Complex.zero_im] at hw; exact lt_irrefl _ hw
  have hz1 : (1 : ℂ) - z ≠ 0 := by
    intro h; have := congrArg Complex.im h
    rw [Complex.sub_im, Complex.one_im, Complex.zero_im] at this; linarith
  have ez : z = (‖z‖ : ℂ) * ωReg := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I z]
    rw [h1, ωReg]
  have ew : w = (‖w‖ : ℂ) * ωReg := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I w]
    rw [h2, ωReg]
  have hprod : (1 - z) * w = 1 := by rw [hwdef]; field_simp
  have hω : ωReg * (1 - ωReg) = 1 := by
    have := one_div_one_sub_ω
    have hne : (1 : ℂ) - ωReg ≠ 0 := by
      intro h; rw [h, div_zero] at this
      have := congrArg Complex.im this
      rw [Complex.zero_im] at this; linarith [ω_im]
    rw [div_eq_iff hne] at this; exact this.symm
  set r := ‖z‖; set s := ‖w‖
  rw [ez, ew] at hprod
  have key : ((s * (1 - r) : ℝ) : ℂ) * ωReg = ((1 - r * s : ℝ) : ℂ) := by
    push_cast; linear_combination hprod - ((r : ℂ) * s) * hω
  have him := congrArg Complex.im key
  rw [Complex.im_ofReal_mul, Complex.ofReal_im] at him
  have hs : s ≠ 0 := norm_ne_zero_iff.2 hw0
  have hr : r = 1 := by
    rcases mul_eq_zero.1 him with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd h hs
      · linarith
    · exact absurd h (ne_of_gt ω_im)
  rw [ez, hr]; simp

end QOU.HyperbolicVolume
