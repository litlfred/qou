/-
  The reflection collapses to a TRAPEZOID REMAINDER — bean `qou-mlgp` (A).

  WHAT THIS PROVES.  `QOU.Knot.FigureEightVolume.sum_log_two_sin_reflect` gives
  the exact reflection `s_k + s_{N−1−k} = −log N`.  Substituting the conjectured
  expansion

      s_k = (N/π)·Λ(θ) − ½·log(2N sin θ) + ε_k,       θ = kπ/N,  h = π/N

  every term cancels and what is left is

      ε_k + ε_{N−1−k} = ½[f(θ) + f(θ+h)] − (1/h)·∫_θ^{θ+h} f,   f = log(2 sin)

  the TRAPEZOID REMAINDER on a single cell.  That was measured to 40 digits in
  `computations/probes/kashaev_reflection_probe.py`; `kashaevErr_add_reflect`
  below makes it a theorem.

  WHY IT MATTERS.  A trapezoid remainder is `O(h²·sup|f''|)` — for `f''=−csc²`,
  `O(h² csc²θ)` in the interior.  So the SYMMETRIC half of (A)'s error is one
  order better than the `O(1/N)` being claimed, and the entire difficulty of (A)
  is in the ANTISYMMETRIC half.  This also converts the structural diagnosis in
  `KashaevProdEndpoint.lean` — that the missing ingredient is the trapezoid
  correction `(f(a)+f(b))/2` rather than any sharpening of the rectangle-rule
  constants — from an analogy into a derivation.

  THE THREE INPUTS, all already in this corpus:
    * `sum_log_two_sin_reflect`   the exact reflection            (KashaevProdEndpoint)
    * `Lob_pi_sub`                `Λ(π−t) = −Λ(t)`, proved below from
                                  `Cl_2_neg` + `Cl_2_add_two_pi`
    * `hasDerivAt_Lob`            `Λ' = −log(2 sin)`              (LobachevskyDerivative)
  the last feeding `integral_log_two_sin`, the fundamental theorem of calculus
  step, which is what turns `Λ(θ+h) − Λ(θ)` into `−∫_θ^{θ+h} f`.

  WHAT IS STILL NOT PROVED.  The ANTISYMMETRIC half.  Numerically it is the
  Euler–Maclaurin `B₂` term `ε_k = −(π/12N)·cot θ + O(1/N³)` (7 digits, five `θ`,
  three `N`), but proving it needs the singular `j = 0` endpoint, where
  `log(2 sin) → −∞` and Stirling rather than Euler–Maclaurin supplies the
  `−½log N`.  The reflection cannot reach it: it pairs `k` with `N−1−k` and both
  endpoints sit outside that pairing.

  -- Ref: [leitner2026] QOU/Knot/KashaevProdEndpoint.lean
  -- Ref: [leitner2026] QOU/Archimedean/LobachevskyDerivative.lean
  -- Ref: [leitner2026] computations/probes/kashaev_reflection_probe.py

Archimedean step: T2 kashaevErr_add_reflect (the reflected trapezoid error of ∫ log(2 sin)).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinReflect
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `Lob_pi_sub`. The remaining 2 statement(s) of this file are one per module in the `KashaevReflectionTrapezoid/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid.KashaevErrAddReflect` for all of them. -/

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **`Λ(π − t) = −Λ(t)`.**  From `Λ(t) = Cl₂(2t)/2`, `2π`-periodicity and
oddness of `Cl₂`: `Cl₂(2π − 2t) = Cl₂(−2t) = −Cl₂(2t)`. -/
theorem Lob_pi_sub (t : ℝ) : Lob (π - t) = -Lob t := by
  unfold Lob
  rw [show 2 * (π - t) = -(2 * t) + 2 * π by ring, Cl_2_add_two_pi, Cl_2_neg]
  ring


end QOU.Knot.FigureEightVolume
