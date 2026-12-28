import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfCoeffLe

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.bound_of_high`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.bound_of_high
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

/-- Every value of `u` is a value on `Im z ≥ 3/4`. -/
theorem MaassWaveformHalf.bound_of_high {M : ℝ}
    (h : ∀ x y : ℝ, 3 / 4 ≤ y → ‖U.u (x + y * I)‖ ≤ M) : ∀ z ∈ upperHalf, ‖U.u z‖ ≤ M := by
  intro z hz
  lift z to UpperHalfPlane using hz
  obtain ⟨g, hg⟩ := ModularGroup.exists_smul_mem_fd z
  have h1 := ModularGroup.three_le_four_mul_im_sq_of_mem_fd hg
  have h2 := (g • z).im_pos
  have h3 : moebius g z = ((g • z : UpperHalfPlane) : ℂ) :=
    (UpperHalfPlane.coe_specialLinearGroup_apply g z).symm
  rw [← U.invariant g z z.im_pos, h3, ← re_add_im ((g • z : UpperHalfPlane) : ℂ)]
  exact h _ _ (by rw [UpperHalfPlane.coe_im]; nlinarith)

end QOU.MassTheory.McSpiritRolenModularResurgence
