import QOU.MassTheory.FiveTwoOhtsukiAlgebra
import QOU.MassTheory.HyperbolicElementaryAlgebra
import QOU.Core.FiveTwoSaddleCubic

/-!
# Ohtsuki's cubic: the complex roots, by algebra on `ℂ`

Ohtsuki's cubic `y³ − 3y² + 2y − 1 = 0` has one real root and a conjugate pair. These
facts about the pair use only the field operations of `ℂ`, conjugation and the real and
imaginary parts, no analysis:

* `one_sub_re_pos`: `Re(1 − y) > 0` at a non-real root, which places `1 − y` in the fourth
  quadrant;
* `xOf_im_ne_zero`, `xOf_mul_self_im_ne_zero`: `x = 1 − 1/y` and `x y = y − 1` stay off the
  real axis;
* `saddle_root_conj_inv`, `conj_inv_im_pos`, `conj_inv_is_five_two_shape`: `conj(1/y)` is a
  root of the `5₂` saddle cubic in the upper half plane.

They were in `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge`, which uses them for its
`arg` and Bloch–Wigner steps; the names and namespace are unchanged.
-/

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open Complex QOU.Archimedean QOU.Core.FiveTwoSaddleCubic

/-! ### `Re(1 − y₀) > 0` — the one place a *root* is analysed, not the cubic

Most facts about the cubic hold at all three roots. The `arg` bookkeeping does not: it
needs to know which quadrant `w = 1 − y` sits in, and that is a fact about the
complex roots specifically.

The elimination is elementary. Writing `w = s + it` and separating `w³ − w + 1 =
0` into real and imaginary parts gives, when `t ≠ 0`,

```
t² = 3s² − 1          (imaginary part, after dividing by t)
8s³ − 2s − 1 = 0      (real part, after substituting)
```

and the second has no root with `s ≤ 0`, because for `r = −s ≥ 0`

```
8r³ − 2r + 1 = 2r(2r−1)² + 8(r − 1/4)² + 1/2 > 0.
```

That decomposition is the whole proof, and it is what `nlinarith` is fed. -/

/-- **`Re(1 − y) > 0` at every non-real root of Ohtsuki's cubic.**

Equivalently `Re y < 1` — measured, `Re y₀ = 0.3376…`. This pins `w = 1 − y` to
the fourth quadrant (together with `Im w = −Im y < 0`), hence
`arg w ∈ (−π/2, 0)`, which is what every `arg` computation below rests on.

The hypothesis is `y.im ≠ 0`, not `0 < y.im`: the statement is about the
conjugate *pair*, and using less than is available keeps the reason visible —
the real root `y = 2.3247…` genuinely has `Re y > 1`, so some hypothesis
excluding it is unavoidable. -/
theorem one_sub_re_pos {y : ℂ} (him : y.im ≠ 0)
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) : 0 < ((1 : ℂ) - y).re := by
  have hw : ((1 : ℂ) - y) ^ 3 - (1 - y) + 1 = 0 := cubic_one_sub h
  set w : ℂ := 1 - y with hwdef
  have hwim : w.im ≠ 0 := by simpa [hwdef] using him
  have hre : (w ^ 3 - w + 1).re = 0 := by rw [hw]; simp
  have him' : (w ^ 3 - w + 1).im = 0 := by rw [hw]; simp
  simp only [Complex.sub_re, Complex.add_re, Complex.one_re, Complex.sub_im, Complex.add_im,
    Complex.one_im, pow_succ, pow_zero, one_mul, Complex.mul_re, Complex.mul_im] at hre him'
  set s := w.re
  set t := w.im
  -- imaginary part, divided by `t ≠ 0`
  have ht2 : t ^ 2 = 3 * s ^ 2 - 1 := by
    have hfac : t * (3 * s ^ 2 - t ^ 2 - 1) = 0 := by linear_combination him'
    rcases mul_eq_zero.mp hfac with h0 | h0
    · exact absurd h0 hwim
    · linarith
  -- real part, with `t²` eliminated
  have hs : 8 * s ^ 3 - 2 * s - 1 = 0 := by linear_combination -hre - 3 * s * ht2
  by_contra hcon
  push_neg at hcon
  nlinarith [mul_nonneg (neg_nonneg.mpr hcon) (sq_nonneg (2 * s + 1)), sq_nonneg (4 * s + 1),
    sq_nonneg s, sq_nonneg (2 * s + 1)]

/-- `x₀ = 1 − 1/y` is off the real axis whenever `y` is: `Im x₀ = −Im (1/y)`. -/
theorem xOf_im_ne_zero {y : ℂ} (hy : y.im ≠ 0) : (xOf y).im ≠ 0 := by
  have hx : (xOf y).im = -(1 / y).im := by unfold xOf; simp
  rw [hx]
  exact neg_ne_zero.mpr (one_div_im_ne_zero hy)


/-- `x₀y₀ = y₀ − 1` is off the real axis at any Ohtsuki shape — the shift is
real, so it moves nothing. -/
theorem xOf_mul_self_im_ne_zero {y : ℂ} (hy : IsOhtsukiShape y) :
    (xOf y * y).im ≠ 0 := by
  rw [xOf_mul_self y hy.ne_zero]
  simpa using ne_of_gt hy.2


/-- `conj (1/y₀)` is a root of the corpus's `5₂` **saddle** cubic. The
conjugation is free because that cubic has real (indeed integer) coefficients;
the inversion is `inv_root_of_ohtsuki_cubic`. -/
theorem saddle_root_conj_inv {y : ℂ} (hy : y ≠ 0)
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) :
    fiveTwoSaddleCubic ((starRingEnd ℂ) (1 / y)) = 0 := by
  have hinv : (1 / y) ^ 3 - 2 * (1 / y) ^ 2 + 3 * (1 / y) - 1 = 0 := by
    simpa only [Ring.inverse_eq_inv', one_div] using
      inv_root_of_ohtsuki_cubic y (isUnit_iff_ne_zero.2 hy) h
  unfold fiveTwoSaddleCubic
  have hc := congrArg (starRingEnd ℂ) hinv
  simpa [Complex.conj_ofNat] using hc


/-- …and it is in the **upper** half plane, which the bare inversion is not:
`Im (1/y) = −Im y/|y|² < 0`, and conjugating flips it back. This is exactly why
the corpus's `y₊` is the conjugate rather than the reciprocal. -/
theorem conj_inv_im_pos {y : ℂ} (hy : 0 < y.im) : 0 < ((starRingEnd ℂ) (1 / y)).im := by
  have hy0 : y ≠ 0 := by intro h; rw [h] at hy; simp at hy
  have hn : 0 < Complex.normSq y := Complex.normSq_pos.mpr hy0
  rw [Complex.conj_im, one_div, Complex.inv_im]
  have : -y.im / Complex.normSq y < 0 := div_neg_of_neg_of_pos (by linarith) hn
  linarith


/-- **The `5₂` shape the corpus triangulates is admissible for Ohtsuki's root.**
Both `FiveTwoTriangulation` side conditions hold at `conj (1/y₀)`, so asking for
that instance asks only for the *geometric* content (`vol = 3·D`), never for an
unchecked algebraic claim. -/
theorem conj_inv_is_five_two_shape {y : ℂ} (hy : IsOhtsukiShape y) :
    fiveTwoSaddleCubic ((starRingEnd ℂ) (1 / y)) = 0
      ∧ 0 < ((starRingEnd ℂ) (1 / y)).im :=
  ⟨saddle_root_conj_inv hy.ne_zero hy.1, conj_inv_im_pos hy.2⟩

end QOU.Archimedean.FiveTwoOhtsukiBridge
