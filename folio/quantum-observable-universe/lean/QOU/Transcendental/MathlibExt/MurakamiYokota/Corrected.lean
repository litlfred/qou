import QOU.Transcendental.MathlibExt.MurakamiYokota.Corrected.LimitZero

/-!
# The theorem of Murakami and Yokota, corrected for real parameters

The printed theorem fails for some purely imaginary `u`; it holds at `u = 0` and for small real `u`.

-- Ref: [murakami-h2011] https://arxiv.org/abs/1102.3530 (Thm 1.2)

Archimedean step: T3 murakami_yokota_corrected
-/

set_option autoImplicit false

open Filter Topology MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- **Murakami and Yokota's theorem on the figure-eight knot, corrected for real `u`.** The theorem,
as printed in [murakami-h2011], says that `log J_N(4₁; exp ((u + 2πi)/N)) / N` has a limit for every
`u` near `0` which is not a rational multiple of `πi`, and for `u = 0`.

1. This is false as printed: every neighbourhood of `0` contains a purely imaginary `u`, not a
   rational multiple of `πi`, for which there is no limit, for any choice of the logarithms.
2. It holds for `u = 0`, with limit `Vol(4₁)/(2π)`.
3. It holds for real `u ≠ 0` with `|u| < log ((3 + √5)/2)`: the limit of `log |J_N| / N` is the real
   part of `S(|u|)/(|u| + 2πi)`, where `S` is the function of Theorem 1.4 of the source, which gives
   the Chern-Simons invariant.

Cited result: arxiv-1102.3530v1#theorem:1.2 (part; missing: the limit for non-real u with non-zero
real part, and for the imaginary u that are not extremely close to rational multiples) -/
theorem murakami_yokota_corrected :
    (∀ U ∈ 𝓝 (0 : ℂ), ∃ u ∈ U, (∀ r : ℚ, u ≠ Real.pi * Complex.I * r) ∧ u.re = 0 ∧
      (¬ ∃ L : ℝ, Tendsto (fun N : ℕ =>
        Real.log ‖coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ / N)
          atTop (𝓝 L)) ∧
      ¬ ∃ (l : ℕ → ℂ) (L : ℂ), (∀ᶠ N in atTop,
        Complex.exp (l N) = coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N) ∧
          Tendsto (fun N : ℕ => l N / N) atTop (𝓝 L)) ∧
    Tendsto (fun N : ℕ => Real.log ‖coloredJones41
      (Complex.exp (2 * Real.pi * Complex.I / N)) N‖ / N) atTop
        (𝓝 (QOU.Knot.FigureEightVolume.VOL_4_1 / (2 * Real.pi))) ∧
    ∀ u : ℝ, u ≠ 0 → |u| < Real.log ((3 + √5) / 2) →
      Tendsto (fun N : ℕ => Real.log ‖coloredJones41
        (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ / N) atTop
          (𝓝 (murakamiS |u| / ((|u| : ℝ) + 2 * Real.pi * Complex.I)).re) := by
  refine ⟨fun U hU => limit_fails hU, limit_zero, fun u hu0 hu1 => ?_⟩
  rcases lt_or_gt_of_ne hu0 with h | h
  · rw [abs_of_neg h] at hu1 ⊢
    refine (norm_log_limit (neg_pos.2 h) hu1).congr fun N => ?_
    rw [norm_neg_real]
  · rw [abs_of_pos h] at hu1 ⊢
    exact norm_log_limit h hu1

end MathlibExt.MurakamiYokota
