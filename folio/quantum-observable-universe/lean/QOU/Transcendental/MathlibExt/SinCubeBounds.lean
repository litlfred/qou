/-
  `sin x > x − x³/6`, `cos x < 1 − x²/2 + x⁴/24`, and `x³cos x < sin³x`.

  THE MATHLIB GAP, IN MATHLIB'S OWN WORDS.  `Trigonometric/Bounds.lean` proves
  `Real.sin_gt_sub_cube : 0 < x → x ≤ 1 → x − x³/4 < sin x`, and its own comment
  above that lemma says: *"the tighter inequality is `sin x > x - x ^ 3 / 6` for
  all `x > 0`, but this inequality has [a simpler proof]"*.  The tighter form is
  not there.  This file supplies it — for ALL `x > 0`, with no upper restriction
  — together with the matching cosine bound and the cubed inequality they give.

  THE LADDER.  Three monotonicity steps, each `f(0) = 0` plus `f′ > 0`, and each
  one feeding the next:

    1. `f  = sin x − x + x³/6`          `f′ = cos x − 1 + x²/2 > 0`
       directly from Mathlib's `one_sub_sq_div_two_lt_cos`.
       ⟹  `sin x > x − x³/6`.

    2. `g  = 1 − x²/2 + x⁴/24 − cos x`  `g′ = sin x − x + x³/6 = f > 0`
       — step 1 IS step 2's derivative positivity.
       ⟹  `cos x < 1 − x²/2 + x⁴/24`.

    3. `(1 − x²/6)³ = 1 − x²/2 + x⁴/12 − x⁶/216` exceeds `1 − x²/2 + x⁴/24`
       exactly when `x² ≤ 9`, so on `(0, π/2)` step 2 gives
       `cos x < (1 − x²/6)³`, hence
       `x³cos x < (x − x³/6)³ < sin³x` by step 1.
       For `x ≥ π/2` it is trivial: `cos x ≤ 0 < sin³x`.

  WHY THIS CORPUS WANTS IT — `qou-mlgp` (A).  `x³cos x < sin³x` on `(0, π)` is
  exactly `logSinc‴ < 0`, i.e. `logSinc″` is MONOTONE.  With
  `QOU/MathlibExt/CorrectedTrapezoid.lean`'s reduction of the order-2 remainder
  from `g⁗` to `g″` (kernel double roots, zero mean), monotone `g″` makes the
  per-cell oscillations TELESCOPE, and the composite error on the sum drops to
  `O(h²·TV(g″)) = O(1/N²)` — below the `O(1/N)` term (A) is extracting.  It
  replaces what would otherwise be an eighth-order cancellation bound on
  `logSinc⁗`.

  -- Ref: [leitner2026] QOU/MathlibExt/CorrectedTrapezoid.lean   (the reduction)
  -- Ref: [leitner2026] QOU/Knot/LogSincNearZero.lean            (|logSinc″| ≤ 1)
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.MeanValue

/-!
# SinCubeBounds

Cubic lower and upper Taylor bounds for `sin` near `0`.

Archimedean step: T3 `sub_cube_div_six_lt_sin`. The remaining 2 statement(s) of this file are one per module in the `SinCubeBounds/` chain; import `QOU.Transcendental.MathlibExt.SinCubeBounds.MulCubeCosLtSinCube` for all of them.

-/

namespace MathlibExt

open Real

/-- **`sin x > x − x³/6` for every `x > 0`** — the tighter form of
`Real.sin_gt_sub_cube`, which Mathlib states only as `x − x³/4` on `(0,1]`.

`f = sin x − x + x³/6` has `f(0) = 0` and `f′ = cos x − 1 + x²/2 > 0`, the
latter being exactly `Real.one_sub_sq_div_two_lt_cos`. -/
theorem sub_cube_div_six_lt_sin {x : ℝ} (hx : 0 < x) :
    x - x ^ 3 / 6 < Real.sin x := by
  have hderiv : ∀ y : ℝ, HasDerivAt (fun z : ℝ => Real.sin z - z + z ^ 3 / 6)
      (Real.cos y - 1 + y ^ 2 / 2) y := by
    intro y
    have h3 : HasDerivAt (fun z : ℝ => z ^ 3) (3 * y ^ 2) y := by
      have h := (hasDerivAt_id y).pow 3; norm_num at h; convert h using 1
    have h := ((Real.hasDerivAt_sin y).sub (hasDerivAt_id y)).add (h3.div_const 6)
    convert h using 1
    ring
  have hmono : StrictMonoOn (fun z : ℝ => Real.sin z - z + z ^ 3 / 6)
      (Set.Ici 0) := by
    refine strictMonoOn_of_deriv_pos (convex_Ici 0)
      (fun y _ => ((hderiv y).continuousAt).continuousWithinAt) ?_
    intro y hy
    rw [interior_Ici, Set.mem_Ioi] at hy
    rw [(hderiv y).deriv]
    linarith [Real.one_sub_sq_div_two_lt_cos (ne_of_gt hy)]
  have := hmono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hx.le) hx
  simp only at this
  norm_num at this
  linarith


end MathlibExt
