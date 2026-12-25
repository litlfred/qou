/-
  Borel-Carathéodory inequality — a Mathlib v4.24.0 gap.

  WHAT IT SAYS. For `f` holomorphic on `ball 0 R` with `f 0 = 0` and a ONE-SIDED
  bound on the real part, `Re f ≤ M`, one gets a TWO-SIDED bound on the modulus:

      ‖f z‖ ≤ 2 M r / (R - r)     for ‖z‖ ≤ r < R.

  That trade — real part in, modulus out — is what makes it load-bearing for
  Hadamard factorization (PI-5 of `HadamardFactorization`, bean
  qou-v4if). There, `f` is a branch of `log` of an entire function of finite
  order; the growth hypothesis bounds `Re log = log‖·‖` from above and says
  nothing about the modulus of the log itself, which is what the polynomial
  degree bound on `g` needs.

  WHY IT IS HERE AND NOT USED FROM MATHLIB. Mathlib v4.24.0 has the Schwarz
  lemma (`Complex.dist_le_div_mul_dist_of_mapsTo_ball`), the maximum modulus
  principle, Jensen's formula (`MeromorphicOn.circleAverage_log_norm`) and the
  Nevanlinna value-distribution cone (`ValueDistribution.logCounting`,
  `.proximity`, `.characteristic`). It does NOT have Borel-Carathéodory —
  checked by enumerating the environment, not by grepping filenames.

  THE PROOF, AND ONE DEVIATION FROM THE TEXTBOOK. The standard route sets
  `g = f/(2M - f)`, notes `‖g‖ ≤ 1`, applies Schwarz to get `‖g z‖ ≤ ‖z‖/R`, and
  then INVERTS the Möbius map, `f = 2Mg/(1+g)`, bounding `‖1+g‖ ≥ 1 - ‖g‖`.
  The inversion is avoidable. From `g·(2M - f) = f` alone,

      ‖f‖ = ‖g‖·‖2M - f‖ ≤ ‖g‖·(2M + ‖f‖)

  by the triangle inequality, and rearranging with `‖g‖ < 1` gives
  `‖f‖ ≤ 2M‖g‖/(1 - ‖g‖)` directly. No Möbius algebra, no division by `1 + g`.

  A SECOND DEVIATION, forced. Mathlib's Schwarz lemma wants `MapsTo f (ball c R)
  (ball (f c) R₂)` — an OPEN ball, so a STRICT bound. `Re f ≤ M` gives `‖g‖ ≤ 1`,
  not `< 1`. Rather than strengthening the hypothesis, the proof applies Schwarz
  with radius `1 + ε` for every `ε > 0` and takes the limit. That keeps the
  hypothesis at `≤`, which is what callers can actually supply.

  SCOPE — read before citing. The hypothesis here is `Re f ≤ M` on the whole
  BALL, not merely on the circle `‖z‖ = R`. The classical statement assumes the
  circle bound and upgrades it by the maximum principle for harmonic functions.
  That upgrade is NOT proved here (Mathlib has the maximum modulus principle for
  holomorphic functions, not obviously the harmonic-function version needed for
  `Re f`), and the ball hypothesis is what the Hadamard application supplies
  anyway. Stated honestly rather than assumed away.

  -- Ref: [leitner2026] Borel-Carathéodory; Titchmarsh, *The Theory of Functions*,
     2nd ed., §5.5; Conway, *Functions of One Complex Variable I*, XI.§1.
-/
import Mathlib.Analysis.Complex.Schwarz
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

namespace BorelCaratheodory

/-! Archimedean step: T3 `norm_le_norm_two_mul_sub`. The remaining 1 statement(s) of this file are one per module in the `BorelCaratheodory/` chain; import `QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe` for all of them. -/

open Metric

/-- If `Re w ≤ M` and `0 < M` then `‖w‖ ≤ ‖2M - w‖`.

This is the engine: it converts a ONE-SIDED bound on the real part into a
TWO-SIDED bound on the modulus of the Möbius transform. Geometrically, the
half-plane `Re w ≤ M` is exactly the set of points at least as close to `0` as
to `2M`. -/
theorem norm_le_norm_two_mul_sub {M : ℝ} (hM : 0 < M) {w : ℂ} (hw : w.re ≤ M) :
    ‖w‖ ≤ ‖(2 * M : ℂ) - w‖ := by
  have h1 : ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]; ring
  have h2 : ‖(2 * M : ℂ) - w‖ ^ 2 = (2 * M - w.re) ^ 2 + w.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]; simp; ring
  have key : w.re ^ 2 ≤ (2 * M - w.re) ^ 2 := by nlinarith [sq_nonneg (w.re - M)]
  have hsq : ‖w‖ ^ 2 ≤ ‖(2 * M : ℂ) - w‖ ^ 2 := by rw [h1, h2]; linarith
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp hsq

/-- `2M - w ≠ 0` whenever `Re w ≤ M` and `0 < M`: its real part is at least `M`. -/
theorem two_mul_sub_ne_zero {M : ℝ} (hM : 0 < M) {w : ℂ} (hw : w.re ≤ M) :
    (2 * M : ℂ) - w ≠ 0 := by
  intro h
  have : ((2 * M : ℂ) - w).re = 0 := by rw [h]; simp
  simp only [Complex.sub_re, Complex.mul_re] at this
  simp at this
  linarith


end BorelCaratheodory
