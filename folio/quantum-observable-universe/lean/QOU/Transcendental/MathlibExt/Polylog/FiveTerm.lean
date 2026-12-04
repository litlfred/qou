import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm

/-!
# The dilogarithm five-term (Abel) relation for `Li₂`, on the unit square

For `0 < x, y < 1` (Zagier, *The dilogarithm function*, §1, eq. (1.4) in the
`Li₂`-normalisation; Lewin, *Polylogarithms and Associated Functions*, (1.20)):

    Li₂(x) + Li₂(y) − Li₂(xy)
      = Li₂((x − xy)/(1 − xy)) + Li₂((y − xy)/(1 − xy))
        + log((1 − x)/(1 − xy)) · log((1 − y)/(1 − xy)).

`Li₂` here is the corpus's real series `QOU.QPochhammer.LiTwo x = Σ_{k≥1} x^k/k²`.

## Where the analysis lives

The derivative-in-`x`-vanishes argument (with `Li₂'(x) = −log(1−x)/x`, Brick A
`hasDerivAt_LiTwo`) and the `x → 0⁺` boundary evaluation are already carried
out, sorry-free, for the **Rogers** normalisation
`L(x) = Li₂(x) + ½ log x · log(1−x)` in
`QOU.QBeta.FiveTwoAbelFiveTerm.rogersL_fiveTerm`. This file does not repeat that
analysis: it transports the Rogers form to the `Li₂` form. With
`A = log x, B = log(1−x), C = log y, D = log(1−y), E = log(1−xy)` every
half-`log·log` correction splits into `A, …, E`, and the five corrections sum to
exactly `−(B − E)(D − E)`, which is the product term above. The content of the
transport is therefore the five `log` splittings (where positivity is used); the
rest is `linear_combination`.

## Already proved elsewhere (not restated here)

* Euler reflection `Li₂(x) + Li₂(1 − x) = π²/6 − log x · log(1 − x)` on `(0,1)`:
  `QOU.Archimedean.LiTwo_reflection'` (`DilogReflection.lean`).
* `Li₂(1/2) = π²/12 − (log 2)²/2`: `QOU.Archimedean.LiTwo_half` (same file).
-/

namespace QOU.Transcendental.Polylog.FiveTerm

open QOU.QPochhammer QOU.Archimedean QOU.QBeta.FiveTwoRogersReflection
open QOU.QBeta.FiveTwoAbelFiveTerm

variable {x y : ℝ}

/-- **Abel's five-term relation for `Li₂`** (Zagier's form, factored arguments).
For `0 < x, y < 1`:
`Li₂(x) + Li₂(y) − Li₂(xy) = Li₂(x(1−y)/(1−xy)) + Li₂(y(1−x)/(1−xy))
  + log((1−x)/(1−xy)) · log((1−y)/(1−xy))`. -/
theorem LiTwo_fiveTerm (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    LiTwo x + LiTwo y - LiTwo (x * y)
      = LiTwo (x * (1 - y) / (1 - x * y)) + LiTwo (y * (1 - x) / (1 - x * y))
        + Real.log ((1 - x) / (1 - x * y)) * Real.log ((1 - y) / (1 - x * y)) := by
  have hd := one_sub_mul_pos hx0 hx1 hy0 hy1
  have h := rogersL_fiveTerm hx0 hx1 hy0 hy1
  unfold rogersL at h
  rw [log_inner_left hx0 hx1 hy0 hy1, log_one_sub_inner_left hx0 hx1 hy0 hy1,
    log_inner_right hx0 hx1 hy0 hy1, log_one_sub_inner_right hx0 hx1 hy0 hy1,
    Real.log_mul (ne_of_gt hx0) (ne_of_gt hy0)] at h
  rw [Real.log_div (by linarith) (ne_of_gt hd), Real.log_div (by linarith) (ne_of_gt hd)]
  linear_combination h

/-- **Abel's five-term relation for `Li₂`**, in the expanded-argument form.
For `0 < x, y < 1`:
`Li₂(x) + Li₂(y) − Li₂(xy) = Li₂((x−xy)/(1−xy)) + Li₂((y−xy)/(1−xy))
  + log((1−x)/(1−xy)) · log((1−y)/(1−xy))`. -/
theorem LiTwo_fiveTerm' (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    LiTwo x + LiTwo y - LiTwo (x * y)
      = LiTwo ((x - x * y) / (1 - x * y)) + LiTwo ((y - x * y) / (1 - x * y))
        + Real.log ((1 - x) / (1 - x * y)) * Real.log ((1 - y) / (1 - x * y)) := by
  rw [show x - x * y = x * (1 - y) by ring, show y - x * y = y * (1 - x) by ring]
  exact LiTwo_fiveTerm hx0 hx1 hy0 hy1

/-- **Five-term relation, Rogers form, restated for reference.** For `0 < x, y < 1`,
with `L(t) = Li₂(t) + ½ log t · log(1−t)`:
`L(x) + L(y) = L(xy) + L(x(1−y)/(1−xy)) + L(y(1−x)/(1−xy))`. -/
theorem rogersL_fiveTerm_add (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    rogersL x + rogersL y
      = rogersL (x * y) + rogersL (x * (1 - y) / (1 - x * y))
        + rogersL (y * (1 - x) / (1 - x * y)) := by
  linear_combination rogersL_fiveTerm hx0 hx1 hy0 hy1

end QOU.Transcendental.Polylog.FiveTerm
