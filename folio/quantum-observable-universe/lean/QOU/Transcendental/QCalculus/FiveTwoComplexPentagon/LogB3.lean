import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogA3

/-!
# `FiveTwoComplexPentagon`, step 42 of 43: `log_B3`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 log_B3
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-- `log B₃ = ½·log t − i·(π − arg a)/3`. -/
theorem log_B3 : Complex.log S.B3
    = ((Real.log S.t : ℝ) : ℂ) / 2 - (((Real.pi - S.a.arg) / 3 : ℝ) : ℂ) * Complex.I := by
  have harg : S.A3.arg ≠ Real.pi := arg_ne_pi_of_im_ne_zero (ne_of_gt S.A3_im_pos)
  show Complex.log ((starRingEnd ℂ) S.A3) = _
  rw [Complex.log_conj _ harg, S.log_A3]
  simp only [map_add, map_div₀, map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I]
  ring

/-- **From a real root, a `SaddleRoots`.** The conjugate pair is
`(2−t)/2 ± i·√(3t²−4t+8)/2`, the roots of the residual quadratic
`x² + (t−2)x + (t²−2t+3)`. -/
noncomputable def ofRealRoot {t : ℝ} (h0 : 0 < t) (h1 : t < 1)
    (hc : t ^ 3 - 2 * t ^ 2 + 3 * t - 1 = 0) : SaddleRoots where
  t := t
  a := (((2 - t) / 2 : ℝ) : ℂ) + ((Real.sqrt (3 * t ^ 2 - 4 * t + 8) / 2 : ℝ) : ℂ) * Complex.I
  ht0 := h0
  ht1 := h1
  hsum := by
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    push_cast
    ring
  hp2 := by
    have hsq : Real.sqrt (3 * t ^ 2 - 4 * t + 8) ^ 2 = 3 * t ^ 2 - 4 * t + 8 :=
      Real.sq_sqrt (disc_pos t).le
    have hI : Complex.I ^ 2 = -1 := Complex.I_sq
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    have hsq' : ((Real.sqrt (3 * t ^ 2 - 4 * t + 8) : ℝ) : ℂ) ^ 2
        = ((3 * t ^ 2 - 4 * t + 8 : ℝ) : ℂ) := by exact_mod_cast hsq
    push_cast at hsq' ⊢
    linear_combination ((1 : ℂ) / 4) * hsq'
      + (-(((Real.sqrt (3 * t ^ 2 - 4 * t + 8) : ℝ) : ℂ) ^ 2) / 4) * hI
  hprod := by
    have hsq : Real.sqrt (3 * t ^ 2 - 4 * t + 8) ^ 2 = 3 * t ^ 2 - 4 * t + 8 :=
      Real.sq_sqrt (disc_pos t).le
    have hI : Complex.I ^ 2 = -1 := Complex.I_sq
    have hsq' : ((Real.sqrt (3 * t ^ 2 - 4 * t + 8) : ℝ) : ℂ) ^ 2
        = ((3 * t ^ 2 - 4 * t + 8 : ℝ) : ℂ) := by exact_mod_cast hsq
    have hcC : ((t : ℝ) : ℂ) ^ 3 - 2 * ((t : ℝ) : ℂ) ^ 2 + 3 * ((t : ℝ) : ℂ) - 1 = 0 := by
      exact_mod_cast hc
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    push_cast at hsq' hcC ⊢
    linear_combination ((t : ℂ) / 4) * hsq'
      + (-(((Real.sqrt (3 * t ^ 2 - 4 * t + 8) : ℝ) : ℂ) ^ 2 * (t : ℂ)) / 4) * hI + hcC
  him := by
    simp only [Complex.add_im, Complex.ofReal_im, Complex.mul_im, Complex.ofReal_re,
      Complex.I_re, Complex.I_im, mul_zero, mul_one, zero_add, add_zero]
    exact div_pos (Real.sqrt_pos.mpr (disc_pos t)) two_pos

end SaddleRoots

end SaddleStructure

/-! ### Complex Rogers reflection

The corpus had `Li₂` **inversion** on `ℂ` but no complex **reflection**. It is
now available, and cheaply: `L′(z) − L′(1−z) = 0` *identically* as a rational
expression — the Rogers half is exactly what makes reflection differentiate to
nothing — and `rogersDomain` is invariant under `z ↦ 1−z` (it is `ℂ` minus both
real cuts, and the involution swaps them). So constancy is immediate on an open
connected set, and the constant is pinned at the real point `1/2` by the real
reflection already proved in the corpus.

With inversion (`MathlibExt.cRogersL_add_inv`) this makes the whole anharmonic
group act on `cRogersL`, which is what Route 58's links G3 and G4 are
evaluations in. -/

section Reflection

open FiveTwoRogersReflection

end Reflection

end QOU.QBeta.FiveTwoComplexPentagon
