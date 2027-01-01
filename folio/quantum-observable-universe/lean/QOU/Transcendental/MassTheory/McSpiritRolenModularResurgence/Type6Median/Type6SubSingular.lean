import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.EulerGammaEq

/-!
# The median sum of the Type-6 series: `type6_sub_singular`

A step of `Type6Median`.

Archimedean step: T2 type6_sub_singular
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The function without its singular part, through the double series. -/
theorem type6_sub_singular {w : ℂ} (hw : 0 < w.im) : type6 w - type6Singular w =
    4 * I / π * (w⁻¹ * -(dbl (I / w) + dbl (-(I / w)))) / 2 := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have ht : -2 * π * I * w = 2 * Real.pi / (I / w) := by
    have := I_ne_zero
    field_simp; linear_combination -I_sq
  have h1 := dbl_add_dbl_neg (re_t hw).2 ht (re_t hw).1
  rw [type6_eq_lam, type6Singular, eulerGamma_eq, h1]
  have := I_ne_zero
  generalize lam (-2 * π * I * w) = L
  generalize log (-2 * π * I * w) = G
  field_simp
  linear_combination (2 * π * I * w - 8 * π * I * w * L + 4 * (G - Real.eulerMascheroniConstant)) *
    I_sq

end QOU.MassTheory.McSpiritRolenModularResurgence
