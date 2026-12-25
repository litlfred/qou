/-
  **The Mahler measure of a linear factor** — the cornerstone of the Jensen form.

  Bean `qou-4lbh`.  ⚠ Mathlib-style, Mathlib imports only, no QOU dependency: liftable
  verbatim.

  ═══ ⚠ THIS REVERSES A RECOMMENDATION ═══

  `qou-4lbh` recorded that the last open step of Roth's lemma — bounding the heights of the
  factors `φₖ, ψₖ` of a separated `P = ∑ₖ φₖ(x)ψₖ(y)` — needs Gelfond's inequality, and that
  the choice was between **filling Mathlib's missing Mahler bridges upstream** and a
  **bare-hands Gelfond inequality on `ℤ[X]`**.  The recommendation given was bare-hands, to
  avoid `ℂ[X]` and circle averages.

  **That was the wrong call, and measuring says so.**  Two things:

  * Gelfond's standard proof *goes through* the Mahler measure.  "Bare-hands" is not a
    shortcut around it; it is a re-derivation of it.
  * Mathlib already has the hard analytic content —
    `circleAverage_log_norm_sub_const_eq_posLog`, i.e. Jensen's formula for a single root.
    What was missing is only its connection to `mahlerMeasure`, which is the one theorem
    below.

  So the upstream route is much cheaper than it looked.  What remains for the Jensen form
  `M(P) = ‖lead P‖ · ∏ max(1, ‖root‖)` is the factorization of a complex polynomial into
  linear factors together with `mahlerMeasure_mul`, both of which Mathlib has.

  ═══ WHAT THIS DOES NOT YET GIVE ═══

  ⚠ The Jensen form is one of *two* bridges.  **Both are now here**, but with a caveat on
  the second that matters — read it before citing anything below.

  * **The Jensen form** `M(P) = ‖lead P‖ · ∏ max(1, ‖root‖)` — `mahlerMeasure_X_sub_C`
    below for one root, `mahlerMeasure_eq_leadingCoeff_mul_prod_roots` for the product.
    ✔ **done.**
  * **The coefficient bridge.**  `mahlerMeasure_le_max_one_sum_norm_coeff` below gives
    `M(p) ≤ max(1, ‖p‖₁)`.  ⚠ **That is weaker than Landau's inequality and must not be
    cited as it.**  Landau is `M(P) ≤ ‖P‖₂ ≤ √(deg+1) · H(P)`, proved through Parseval; the
    bound below goes through the crude sup bound on the circle, and `‖p‖₁ ≤ (deg+1) · H(p)`
    loses a factor `√(deg+1)` against it.

    It is nevertheless enough downstream.  Gelfond then reads `∏ H(pᵢ) ≤ 2^{deg}(deg+1)H(p)`
    rather than `2^{deg}√(deg+1)H(p)`, and that extra polynomial factor is invisible beside
    the exponential constants Roth's lemma already carries.
  * **The reverse bridge** `‖coeff k p‖ ≤ 2^{deg p} · M(p)` —
    `norm_coeff_le_two_pow_mul_mahlerMeasure`.  ✔ **done**, by Vieta over the Jensen form.

  With all three, Gelfond's inequality is assembly: `M` is multiplicative over a
  factorization (Mathlib's `mahlerMeasure_mul`), the reverse bridge takes each factor's
  measure up to its height, and the coefficient bound brings the product's measure down from
  its height.
-/
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLog
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

open Real Finset

namespace Polynomial

/-! Archimedean step: T3 `mahlerMeasure_X_sub_C`. The remaining 11 statement(s) of this file are one per module in the `MahlerJensen/` chain; import `QOU.Transcendental.MathlibExt.MahlerJensen.MahlerMeasureLeSumInt` for all of them. -/

/- Port note (Lean v4.35 / Mathlib 56a0058): Mathlib now ships declarations named
`mahlerMeasure_X_sub_C`, `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`,
`norm_coeff_le_choose_mul_mahlerMeasure`, `mahlerMeasure_le_sum_norm_coeff` and
`Multiset.norm_prod`. The local versions below keep their statements and proofs and carry a
prime to avoid the name clash. -/

/-- **The Mahler measure of a linear factor:** `M(X − a) = max(1, ‖a‖)`.

This is Jensen's formula for a single root.  Mathlib supplies the analytic content
(`circleAverage_log_norm_sub_const_eq_posLog`) but does not connect it to `mahlerMeasure`. -/
theorem mahlerMeasure_X_sub_C' (a : ℂ) :
    (X - C a : ℂ[X]).mahlerMeasure = max 1 ‖a‖ := by
  have hne : (X - C a : ℂ[X]) ≠ 0 := X_sub_C_ne_zero a
  have hpos : (0 : ℝ) < max 1 ‖a‖ := lt_of_lt_of_le one_pos (le_max_left _ _)
  have hlog : (X - C a : ℂ[X]).logMahlerMeasure = Real.log (max 1 ‖a‖) := by
    rw [logMahlerMeasure_def]
    have heval : (fun x : ℂ => Real.log ‖eval x (X - C a : ℂ[X])‖)
        = fun x : ℂ => Real.log ‖x - a‖ := by
      funext x
      simp
    rw [heval, circleAverage_log_norm_sub_const_eq_posLog,
      posLog_eq_log_max_one (norm_nonneg a)]
  rw [mahlerMeasure, if_pos hne, hlog, Real.exp_log hpos]


end Polynomial
