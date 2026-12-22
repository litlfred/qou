/-
  Borel resummation — the Laplace term-wise engine (bean el8w tranche 3).

  This is the "second half" the header of `QOU/Mathlib/BorelResummation.lean`
  names as the genuine Mathlib gap: the Laplace resummation
  `∫₀^∞ e^{−t} φ(z t) dt` that recovers `Σ aₙ zⁿ` from its Borel transform
  `φ`. Tranche 2 (`BorelResummation.lean`) proved the hypothesis half —
  Gevrey-1 ⇒ Borel-disc convergence, sorry-free. This file proves the
  TERM-WISE ENGINE of the resummation, now that the Gamma / measure-theory
  olean cone is available:

    * `laplace_pow_eq_factorial`:  `∫₀^∞ e^{−t} tⁿ dt = n!`  — the atomic
      identity the whole resummation rests on (Euler's Gamma integral at a
      natural argument), transcribed from `Real.Gamma_eq_integral` +
      `Real.Gamma_nat_eq_factorial`.
    * `laplace_borel_term`:  `∫₀^∞ e^{−t} (aₙ/n!)(z t)ⁿ dt = aₙ zⁿ`  — the
      n-th Borel-transform term Laplace-integrates back EXACTLY to the n-th
      term of the original series. This is the mechanism by which the Laplace
      transform of the Borel sum reproduces the divergent series term by term.

  What is STILL the documented gap (not in this file, honestly not faked): the
  interchange of `∑` and `∫₀^∞` under a Gevrey-1 dominating bound (dominated
  convergence over the Borel disc) and the Watson / Nevanlinna–Sokal
  UNIQUENESS theorem. Those upgrade the per-term engine to the full
  resummation-recovers-the-function statement; next el8w tranche.

  Archimedean (ℝ): genuinely archimedean — Euler's integral, `Real.exp`,
  measure theory on `Set.Ioi 0` (§7c).

  -- Ref: [sokal1980] https://doi.org/10.1063/1.524408
-/

import QOU.Transcendental.MathlibExt.BorelLaplace.LintegralEnormBorelIntegrand
import QOU.Transcendental.MathlibExt.BorelResummation
import QOU.Transcendental.MathlibExt.BorelResummation.AbsBorelTransformValueLeOfGevrey1
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!

This file is split into a chain under `BorelLaplace/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace Borel
open scoped Nat
open MeasureTheory Set
open scoped ENNReal

/-- The **Borel sum** of `a` at `z`: the Laplace transform of the pointwise Borel
    transform `φ(w) = ∑' n, borelCoeff a n · wⁿ` along `ℝ₊`,
    `∫₀^∞ e^{−t} φ(z t) dt`. -/
noncomputable def borelSum (a : ℕ → ℝ) (z : ℝ) : ℝ :=
  ∫ t in Ioi (0 : ℝ), Real.exp (-t) * ∑' n, borelCoeff a n * (z * t) ^ n
end Borel
