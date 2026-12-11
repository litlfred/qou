import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# `ComplexVolumeZeta4Partner`, step 1 of 13: `cosh_rot`

Split from `QOU.Transcendental.MassTheory.ComplexVolumeZeta4Partner` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexVolumeZeta4Partner.lean`.

Archimedean step: T1 cosh_rot
-/

namespace QOU.Mass.ComplexVolumeZeta4Partner

open Complex

/-- The complex-volume fibre model on a complex argument: `V₀(z) = cosh z + i·sinh z`. -/
noncomputable def vModel (z : ℂ) : ℂ := Complex.cosh z + Complex.I * Complex.sinh z

/-- `cosh(z + iπ/2) = i·sinh z` (the ζ₄ moderator, re-derived self-contained). -/
theorem cosh_rot (z : ℂ) :
    Complex.cosh (z + (↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I * Complex.sinh z := by
  rw [Complex.cosh_add]
  have h0 : Complex.cosh ((↑(Real.pi / 2) : ℂ) * Complex.I) = 0 := by
    rw [Complex.cosh_mul_I, ← Complex.ofReal_cos, Real.cos_pi_div_two, Complex.ofReal_zero]
  have h1 : Complex.sinh ((↑(Real.pi / 2) : ℂ) * Complex.I) = Complex.I := by
    rw [Complex.sinh_mul_I, ← Complex.ofReal_sin, Real.sin_pi_div_two, Complex.ofReal_one,
      one_mul]
  rw [h0, h1]; ring

end QOU.Mass.ComplexVolumeZeta4Partner
