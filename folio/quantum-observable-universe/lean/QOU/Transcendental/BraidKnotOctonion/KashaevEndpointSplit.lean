/-
  The endpoint, split off exactly — bean `qou-mlgp` (A).

  THE OBSTRUCTION THIS REMOVES.  Every previous attempt at (A) foundered at
  `j = 0`, where `log(2 sin(jπ/N)) → −∞`.  Euler–Maclaurin does not apply to a
  singular integrand, and that endpoint is exactly where the `−½log N` and the
  additive constant of

      s_k = (N/π)·Λ(θ) − ½·log(2N sin θ) + O(1/N),      θ = kπ/N

  come from.  `KashaevProdEndpoint.lean` pinned the far endpoint and
  `KashaevReflectionTrapezoid.lean` disposed of the symmetric half; both left
  `j = 0` untouched, and the reflection provably cannot reach it (it pairs `k`
  with `N−1−k`, and both endpoints sit outside that pairing).

  THE MOVE.  Do not estimate the singularity — SUBTRACT it.  Writing
  `log(2 sin x) = log(2x) + logSinc x` with `logSinc x := log(sin x) − log x`,

      ∑_{j=1}^{k} log(2 sin(jπ/N)) = k·log(2π/N) + log(k!) + ∑_{j=1}^{k} logSinc(jπ/N)

  exactly, for every `N` and every `k < N` (`sum_log_two_sin_split`).  All three
  pieces are now benign:

    * `k·log(2π/N)` is closed form;
    * `log(k!)` is Stirling — `Real.Stirling.le_log_factorial_stirling` in
      Mathlib gives `k log k − k + ½log k + ½log(2π) ≤ log k!` effectively, for
      every `k ≠ 0`;
    * `∑ logSinc(jπ/N)` is a Riemann sum of a function that is CONTINUOUS at `0`
      (`logSinc → 0`) and EVEN (`logSinc_neg` below), hence has vanishing odd
      derivatives at `0`.  Euler–Maclaurin applies with no singular endpoint at
      all.

  THAT THE BOOKKEEPING CLOSES is checked in
  `computations/probes/kashaev_endpoint_split_probe.py` (5 assertions):
  the split is exact; the `logSinc` sum minus its Euler–Maclaurin approximant is
  `O(h³)` with `|·|·N³ = 0.0222` flat to 1.0001× across `N = 100…800`; and
  reassembling gives `s_k` to `O(1/N³)` with `|·|·N³ = 0.0669` flat to
  1.007× across `N = 400…1600`.  In the reassembly the
  `+1/(12k)` of Stirling and the `−(h/12)·(1/θ)` coming from
  `logSinc′(x) = cot x − 1/x` cancel identically, leaving exactly the measured
  `−(π/12N)·cot θ`.

  WHAT REMAINS, AND THE PRECISE MATHLIB GAP.  Two things.
    (1) Euler–Maclaurin for a smooth function on a compact interval — needed to
        turn `∑ logSinc(jh)` into `(1/h)∫₀^θ logSinc + ½logSinc(θ) + (h/12)·
        logSinc′(θ) + O(h³)`.  Mathlib has `Polynomial.bernoulli` and
        `sum_range_pow_eq_bernoulli` but no Euler–Maclaurin summation formula.
    (2) The `1/(12k)` term of Stirling.  Mathlib's own docstring on
        `le_log_factorial_stirling` says so: "Sharper bounds due to Robbins are
        available, but are not yet formalised. These would add lower order terms
        (beginning with `(12 * n)⁻¹`)."  Without it the reassembly proves the
        `O(1/N)` form of (A) but not the `−(π/12N)cot θ` refinement, because the
        cancellation above needs both halves.

  So (A) is no longer blocked on a singularity.  It is blocked on two standard,
  clearly-named pieces of analysis that Mathlib does not yet have.

  -- Ref: [leitner2026] QOU/Knot/KashaevProdEndpoint.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevReflectionTrapezoid.lean
  -- Ref: [leitner2026] computations/probes/kashaev_endpoint_split_probe.py
  -- Ref: [leitner2026] computations/probes/kashaev_reflection_probe.py

Archimedean step: T2 sum_log_two_sin_split (the horn split log(2 sin x) = log(2x) + logSinc x).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid.KashaevErrAddReflect

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `logSinc_zero`. The remaining 2 statement(s) of this file are one per module in the `KashaevEndpointSplit/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.SumLogTwoSinSplit` for all of them. -/

open Real

/-- `logSinc x = log(sin x) − log x`, i.e. `log(sin x / x)` where that is
defined.  The regular part of `log(2 sin)` after the `log(2x)` singularity is
subtracted. -/
noncomputable def logSinc (x : ℝ) : ℝ := Real.log (Real.sin x) - Real.log x

/-- `logSinc 0 = 0` — the singularity really is gone (`Real.log 0 = 0` in
Mathlib's convention, and `sin 0 = 0`, so both terms vanish).  The analytic
content is that `log(sin x / x) → 0` as `x → 0`; this is the value the
continuous extension takes. -/
@[simp] theorem logSinc_zero : logSinc 0 = 0 := by
  simp [logSinc]


end QOU.Knot.FigureEightVolume
