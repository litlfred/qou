import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.AntitoneOnLogSincDeriv

/-
  `logSinc` near `0` — and why `qou-mlgp` (A) does NOT need it to be `C⁴` there.

  A CORRECTION TO THE PREVIOUS ROUND.  `CompositeEulerMaclaurin.lean`'s header
  says the last thing standing between this corpus and (A) is exhibiting the
  analytic extension of `logSinc` at `0`, because the composite rule was applied
  on `[0, θ]` and `logSinc x = log(sin x) − log x` is not differentiable at `0`
  as literally written.  That framing was wrong — not about the mathematics, but
  about what (A) needs.  The requirement is an artefact of putting the left
  endpoint at `0`, and it disappears if the grid starts at `h` instead.

  APPLY THE COMPOSITE RULE ON `[h, θ]`, NOT `[0, θ]`.  The Kashaev sum is
  `∑_{j=1}^{k} logSinc(jh)` — it starts at `j = 1`, so `[h, θ]` with `k−1` cells
  is the natural interval anyway, and it never touches `0`.  What that costs is
  three boundary terms at the left end:

      (1/h)·∫_0^h logSinc,      ½·logSinc(h),      (h/12)·logSinc′(h)

  and ALL THREE ARE `O(h²) = O(1/N²)` — one order BELOW the `O(1/N)` term (A) is
  chasing.  Measured at `N = 100…800` they are `≈ −0.55/N²`, `−0.82/N²`,
  `−0.27/N²`.  So they do not enter the answer at all.

  (They are also not independently interesting: their leading parts cancel
  exactly.  With `logSinc x = −x²/6 + O(x⁴)` the three contribute
  `−h²/18 + h²/12 − h²/36 = 0`, which is why the `[0,θ]` and `[h,θ]` forms of
  the expansion agree to `O(h⁴)`.)

  WHAT IS ACTUALLY NEEDED, THEN, is not `C⁴` at `0` but two elementary bounds
  near `0`, and this file proves the first of them:

      −x²/3  ≤  logSinc x  ≤  0        for  0 < x ≤ 1

  from `Real.sin_lt`, `Real.sin_gt_sub_cube` and `Real.log_le_sub_one_of_pos`.
  No analytic extension, no power series, no removable-singularity machinery.

  THE DERIVATIVE BOUND is here too: `|logSinc′ x| ≤ x` on `(0,1]`, equivalently
  `|x cos x − sin x| ≤ x²·sin x`.  Both halves are monotonicity arguments from
  `f(0) = 0` and `f′ > 0`:

      u = sin x − x cos x                 u(0) = 0,  u′ = x sin x > 0
      v = x² sin x − sin x + x cos x      v(0) = 0,  v′ = x(sin x + x cos x) > 0

  the first giving `x cos x − sin x < 0` (so the absolute value opens as
  `sin x − x cos x`), the second giving `sin x − x cos x < x² sin x`.

  Note that mere BOUNDEDNESS of `logSinc′` would not do: it gives `O(h)` for the
  `(h/12)·logSinc′(h)` term, the same order as the answer being chased.  What is
  needed is `logSinc′(x) → 0` as `x → 0⁺`, and `|logSinc′ x| ≤ x` is the
  cheapest clean way to say it.

  -- Ref: [leitner2026] QOU/Knot/KashaevEndpointSplit.lean          (defines logSinc)
  -- Ref: [leitner2026] QOU/MathlibExt/CompositeEulerMaclaurin.lean (the rule applied)

-/

/-!

The earlier steps of this file are a chain of modules under `LogSincNearZero/`, one
archimedean step each (issue #12834).

Archimedean step: T3 abs_sum_logSinc_sub_euler_maclaurin
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### The composite rule, instantiated at `logSinc`

Every hypothesis is now in hand, so this is a direct application.  The grid is
`h, 2h, …, (m+1)h` — it starts at `h`, never touching `0`, which is the whole
reason no regularity at `0` is needed.
-/

/-- **The Euler–Maclaurin expansion of `∑_{j=1}^{m+1} logSinc(jh)`.**

    | ∑_{j=0}^{m} logSinc(h+jh)
        − [ (1/h)∫_h^{h+mh} logSinc + ½(logSinc h + logSinc(h+mh))
            + (h/12)(logSinc′(h+mh) − logSinc′(h)) ] |
      ≤ (h²/12)·(logSinc″(h) − logSinc″(h+mh))

i.e. the `B₂` term appears once and the error is `O(h²)` — an order below the
`O(1/N)` term `qou-mlgp` (A) extracts.

This is `MathlibExt.abs_integral_sub_composite_le_osc` at `g = logSinc`,
`a = h`, divided through by `h`.  The four hypotheses it needs are
`hasDerivAt_logSinc`, `hasDerivAt_logSinc_deriv`, continuity of `logSinc″` (from
`hasDerivAt_logSinc_deriv2`), and `antitoneOn_logSinc_deriv`. -/
theorem abs_sum_logSinc_sub_euler_maclaurin {h : ℝ} (hh : 0 < h) (m : ℕ)
    (hlt : h + m * h < π) :
    |(∑ j ∈ Finset.range (m + 1), logSinc (h + j * h))
        - ((1 / h) * (∫ x in h..(h + m * h), logSinc x)
           + (logSinc h + logSinc (h + m * h)) / 2
           + (h / 12) * ((Real.cos (h + m * h) / Real.sin (h + m * h)
                            - 1 / (h + m * h))
                         - (Real.cos h / Real.sin h - 1 / h)))|
      ≤ h ^ 2 / 12 * ((1 / h ^ 2 - 1 / Real.sin h ^ 2)
          - (1 / (h + m * h) ^ 2 - 1 / Real.sin (h + m * h) ^ 2)) := by
  have hmR : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
  have hle : h ≤ h + (m : ℝ) * h := by nlinarith
  have hmem : ∀ x ∈ Set.Icc h (h + (m : ℝ) * h), 0 < x ∧ x < π := by
    intro x hx
    rw [Set.mem_Icc] at hx
    exact ⟨lt_of_lt_of_le hh hx.1, lt_of_le_of_lt hx.2 hlt⟩
  have hcomp := MathlibExt.abs_integral_sub_composite_le_osc
    (g := logSinc) (g₁ := fun x => Real.cos x / Real.sin x - 1 / x)
    (g₂ := fun x => 1 / x ^ 2 - 1 / Real.sin x ^ 2) (a := h) hh m
    (fun x hx => by
      obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_logSinc h0 hpi)
    (fun x hx => by
      obtain ⟨h0, hpi⟩ := hmem x hx; exact hasDerivAt_logSinc_deriv h0 hpi)
    (fun x hx => by
      obtain ⟨h0, hpi⟩ := hmem x hx
      exact ((hasDerivAt_logSinc_deriv2 h0 hpi).continuousAt).continuousWithinAt)
    (antitoneOn_logSinc_deriv hh hlt)
  -- divide the composite bound through by `h`
  have hkey : (∑ j ∈ Finset.range (m + 1), logSinc (h + (j : ℝ) * h))
      - ((1 / h) * (∫ x in h..(h + (m : ℝ) * h), logSinc x)
         + (logSinc h + logSinc (h + (m : ℝ) * h)) / 2
         + (h / 12) * ((Real.cos (h + (m : ℝ) * h) / Real.sin (h + (m : ℝ) * h)
                          - 1 / (h + (m : ℝ) * h))
                       - (Real.cos h / Real.sin h - 1 / h)))
      = -(1 / h) * ((∫ x in h..(h + (m : ℝ) * h), logSinc x)
          - (h * (∑ j ∈ Finset.range (m + 1), logSinc (h + (j : ℝ) * h))
             - h / 2 * (logSinc h + logSinc (h + (m : ℝ) * h))
             - h ^ 2 / 12 * ((Real.cos (h + (m : ℝ) * h) / Real.sin (h + (m : ℝ) * h)
                                - 1 / (h + (m : ℝ) * h))
                             - (Real.cos h / Real.sin h - 1 / h)))) := by
    field_simp
    ring
  rw [hkey, abs_mul, abs_neg, abs_of_pos (show (0 : ℝ) < 1 / h from by positivity)]
  have hb : |(∫ x in h..(h + (m : ℝ) * h), logSinc x)
      - (h * (∑ j ∈ Finset.range (m + 1), logSinc (h + (j : ℝ) * h))
         - h / 2 * (logSinc h + logSinc (h + (m : ℝ) * h))
         - h ^ 2 / 12 * ((Real.cos (h + (m : ℝ) * h) / Real.sin (h + (m : ℝ) * h)
                            - 1 / (h + (m : ℝ) * h))
                         - (Real.cos h / Real.sin h - 1 / h)))|
      ≤ h ^ 3 / 12 * ((1 / h ^ 2 - 1 / Real.sin h ^ 2)
          - (1 / (h + (m : ℝ) * h) ^ 2 - 1 / Real.sin (h + (m : ℝ) * h) ^ 2)) := hcomp
  refine le_trans (mul_le_mul_of_nonneg_left hb (by positivity)) (le_of_eq ?_)
  field_simp
  try ring

end QOU.Knot.FigureEightVolume
