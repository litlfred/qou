import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Cusp.LogDivOfRe

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 obstruction at a rational cusp: `isBorelLaplaceSum_type6'`

A step of `Type6Cusp`.

Archimedean step: T2 isBorelLaplaceSum_type6'
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The two lateral sums of the Type-6 series: `ε = 1` for `cos θ > 0`, `ε = -1` for `cos θ < 0`. -/
theorem isBorelLaplaceSum_type6' {ε : ℝ} (hε : ε = 1 ∨ ε = -1) {θ : ℝ} {w : ℂ} (hw : 0 < w.im)
    (h : 0 < Real.cos (θ - w.arg)) (hθ : 0 < ε * Real.cos θ) :
    IsBorelLaplaceSum type6Series θ w
      (type6 w - type6Singular w + ε * w⁻¹ * (1 - type6 (-1 / w))) := by
  have h0 := isBorelLaplaceSum_type6 hw h (by rintro h0; rw [h0, mul_zero] at hθ; exact hθ.false)
  have h1 := dbl_sub_dbl_neg (re_t hw).2
  have hw0 : w ≠ 0 := by rintro rfl; simp at hw
  have h2 : type6 (-1 / w) = 1 - 4 * lam (2 * π * (I / w)) := by
    rw [type6_eq_lam]; congr 3; ring
  convert h0 using 1
  rw [type6_sub_singular hw, h2]
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hI := I_sq
  generalize lam (2 * π * (I / w)) = L at *
  rcases hε with rfl | rfl
  · rw [if_pos (by linarith)]
    have h3 : dbl (I / w) = dbl (-(I / w)) + 2 * π * I * L := by linear_combination h1
    rw [h3]; field_simp; push_cast; linear_combination (8 * π * L) * hI
  · rw [if_neg (by linarith)]
    have h3 : dbl (I / w) = dbl (-(I / w)) + 2 * π * I * L := by linear_combination h1
    rw [h3]; field_simp; push_cast; linear_combination (-8 * π * L) * hI

end QOU.MassTheory.McSpiritRolenModularResurgence
