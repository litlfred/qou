/-
  THE RATIO `g_{k+d}/g_k` AGAINST A GAUSSIAN — gap (B), second half.

  Step 8 (`GaussianThetaBound`) says a Gaussian sum equals its integral with an
  exponentially small error.  To use that on `⟨4₁⟩_N = ∑_k g_k` one first has to
  know that the summand IS a Gaussian, and that is what this file starts.

  Step 5's tail bounds are one-sided: `g_{k*+d} ≤ g_{k*}e^{−√3πd(d−1)/N}` and a
  matching lower bound with a different constant.  They confine the sum to a
  `√N` window and are lossy in the constant by construction — a tangent line
  and a secant line are not the same line.

  Step 6 is a far better tool for this, and it is what the file uses:
  `log_kashaevProd_asymptotic` pins `log g_k` to `O(1/N²)` UNIFORMLY, so the
  difference of two of them pins the ratio to `O(1/N²)` as well, with no
  one-sidedness anywhere.  Taylor-expanding `Λ` about `θ_k` then produces the
  Gaussian:

      log(g_{k'}/g_k) = 2u·log(2 sin θ_k) + (πu²/N)·cot θ_k
                        + [log(2N sin θ_{k'}) − log(2N sin θ_k)]
                        + (π/6N)[cot θ_{k'} − cot θ_k]
                        + O(1/N²) + O(M|u|³/N²),        u = k' − k.

  The quadratic term `(πu²/N)cot θ_k` is the Gaussian: at the saddle
  `cot θ* = −√3`, so `a = √3π/N` — exactly the `a` whose `√(π/a) = √N·3^{−1/4}`
  step 8 evaluates.  **The `3` in `c_σ = 3^{−1/4}` is `Λ″(5π/6)` and nothing
  else.**

  The LINEAR term `2u·log(2 sin θ_k)` does not vanish.  It vanishes only at
  exactly `θ_k = 5π/6`, and `⌊5N/6⌋` misses that by up to `5π/6N`; the term is
  therefore `O(u/N)`, a tilt of the Gaussian rather than a perturbation of it.
  That is not an error to be bounded away — it is a genuine shift of the
  summation centre, and `hasSum_gaussian_theta_tilt` is the reason it costs
  nothing in the end.

  -- Ref: [leitner2026] QOU/Knot/KashaevPeakValue.lean
  -- Ref: [leitner2026] QOU/Knot/LobTaylorSaddle.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianThetaBound.lean

Archimedean step: T2 abs_log_kashaevProd_ratio_gaussian (the Gaussian expansion of the term ratio).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-! Archimedean step: T3 `abs_log_kashaevProd_sub_main_le`. The remaining 5 statement(s) of this file are one per module in the `KashaevRatioExpansion/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian` for all of them. -/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- The error bound of `log_kashaevProd_asymptotic`, named. -/
noncomputable def logKashaevErr (N k : ℕ) : ℝ :=
  2 * (1 / (144 * (k : ℝ) ^ 2) + 7 / 12 * (π / (N : ℝ)) ^ 2
       + (π / (N : ℝ)) ^ 2 / (12 * Real.sin ((k : ℝ) * π / N) ^ 2))

/-- The main term of `log_kashaevProd_asymptotic`, named. -/
noncomputable def logKashaevMain (N k : ℕ) : ℝ :=
  -(2 * (N : ℝ) / π) * Lob ((k : ℝ) * π / N)
  + Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N))
  + (π / (6 * (N : ℝ))) * (Real.cos ((k : ℝ) * π / N)
                           / Real.sin ((k : ℝ) * π / N))

/-- `log_kashaevProd_asymptotic`, in the named form. -/
theorem abs_log_kashaevProd_sub_main_le {N k : ℕ} (hk : 1 ≤ k) (hkN : k < N)
    (hN : 4 ≤ N) :
    |Real.log (kashaevProd N k) - logKashaevMain N k| ≤ logKashaevErr N k :=
  log_kashaevProd_asymptotic hk hkN hN


end QOU.Knot.FigureEightVolume
