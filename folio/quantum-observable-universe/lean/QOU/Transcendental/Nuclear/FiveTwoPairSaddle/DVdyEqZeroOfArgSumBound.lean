import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal
import QOU.Nuclear.FiveTwoPairConj

/-!
# `FiveTwoPairSaddle`, step 1 of 13: `dVdy_eq_zero_of_argSum_bound`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 dVdy_eq_zero_of_argSum_bound
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex Real QOU.MathlibExt

/-- The quantity `exists_int_dVdy_mul` pins to `2πℤ`: the imaginary part of
`−∂V/∂y · y`, written out. -/
noncomputable def argSum (x y : ℂ) : ℝ :=
  (1 - y).arg + (1 - x * y).arg + (1 - y / x).arg - 2 * (-y).arg

/-- **The reduction: any bound under `2π` gives `∂V/∂y = 0`.**

`exists_int_dVdy_mul` gives `∂V/∂y·y = −k·2πi`; its imaginary part is
`−argSum x y = −k·2π`. So `argSum` is an integer multiple of `2π`, and a strict
bound by `2π` forces the integer to be `0`. -/
theorem dVdy_eq_zero_of_argSum_bound {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hc : curve x y = 0) (hb : |argSum x y| < 2 * Real.pi) :
    dVdy x y = 0 := by
  obtain ⟨k, hk⟩ := exists_int_dVdy_mul hx hy h1 h2 h3 hc
  -- the same product, written out
  have hexp : dVdy x y * y =
      -Complex.log (1 - y) - Complex.log (1 - x * y) - Complex.log (1 - y / x)
        + 2 * Complex.log (-y) := by
    rw [dVdy, div_mul_cancel₀ _ hy]
  -- imaginary parts
  have hL : -(1 - y).arg - (1 - x * y).arg - (1 - y / x).arg + 2 * (-y).arg
      = -((k : ℝ) * (2 * Real.pi)) := by
    have h := congrArg Complex.im (hexp.symm.trans hk)
    simpa [Complex.log_im, Complex.sub_im, Complex.add_im, Complex.neg_im,
      Complex.mul_im, Complex.mul_re, Complex.I_im, Complex.I_re,
      Complex.intCast_im, Complex.intCast_re, Complex.ofReal_im,
      Complex.ofReal_re] using h
  have hS : argSum x y = (k : ℝ) * (2 * Real.pi) := by
    simp only [argSum]
    linarith
  -- an integer multiple of `2π` that is smaller than `2π` in absolute value
  have hpi : (0 : ℝ) < 2 * Real.pi := by positivity
  have hk0 : k = 0 := by
    by_contra hne
    have h1k : (1 : ℝ) ≤ |(k : ℝ)| := by
      have : (1 : ℤ) ≤ |k| := Int.one_le_abs (by exact_mod_cast hne)
      calc (1 : ℝ) ≤ ((|k| : ℤ) : ℝ) := by exact_mod_cast this
        _ = |(k : ℝ)| := by push_cast [Int.cast_abs]; rfl
    rw [hS, abs_mul, abs_of_pos hpi] at hb
    nlinarith
  rw [hk0] at hk
  simp only [Int.cast_zero, zero_mul, neg_zero] at hk
  exact (mul_eq_zero.1 hk).resolve_right hy

end QOU.QBeta.FiveTwoDeformedSaddle
