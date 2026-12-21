/-
  `⟨4₁⟩_N` BOUNDED ABOVE AND BELOW, WITH NO `g_{k*}` LEFT IN IT.

  Step 18 gives `⟨4₁⟩_N` as `g_{k*}·(model ± err)`.  Step 7 gives `log g_{k*}`
  to `O(1/N)`.  Putting them together removes the peak term entirely:

      e^{P−E}·(model − err)  ≤  ⟨4₁⟩_N  ≤  e^{P+E}·(model + err)

  with `P = −(2N/π)Λ(5π/6) + log(2N sin θ_{k*}) + (π/6N)cot θ_{k*}` and `E` step
  7's error.

  **`P` is where the volume enters.**  `−(2/π)Λ(5π/6)` is `Vol(4₁)/2π`, so the
  first term of `P` is `N·Vol(4₁)/2π` — the exponential growth rate of the
  volume conjecture.  The second is `log N + log(2 sin θ_{k*}) ≈ log N`, and
  `model ≈ 3^{−1/4}√N`.  Multiply: `⟨4₁⟩_N ≈ 3^{−1/4}·N^{3/2}·e^{N·Vol/2π}`.

  `model` and `err` stay abstract.  A caller supplies them from step 18, and
  the only thing this file needs to know about them is `err ≤ model`, which is
  what makes the lower bound non-vacuous.

  -- Ref: [leitner2026] QOU/Knot/KashaevFullSum.lean
  -- Ref: [leitner2026] QOU/Knot/KashaevLogAsymptotic.lean

Archimedean step: T2 kashaev_bounds_of_model (the peak-term bounds read through the log asymptotic).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `abs_log_kashaevProd_argmax_le`. The remaining 2 statement(s) of this file are one per module in the `KashaevAsymptoticBounds/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds.KashaevBoundsOfModel` for all of them. -/

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky

/-- The main term of `log g_{k*}` — step 7's, named. -/
noncomputable def peakLogMain (N : ℕ) : ℝ :=
  -(2 * (N : ℝ) / π) * Lob (5 * π / 6)
  + Real.log (2 * N * Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N))
  + (π / (6 * N)) * (Real.cos (((5 * N / 6 : ℕ) : ℝ) * π / N)
                     / Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N))

/-- The error of `log g_{k*}` — step 7's, named. -/
noncomputable def peakLogErr (N : ℕ) : ℝ :=
  2 * (1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
       + (π / N) ^ 2
         / (12 * Real.sin (((5 * N / 6 : ℕ) : ℝ) * π / N) ^ 2))
  + (2 * (N : ℝ) / π) * (Real.sqrt 3 * (π / N) ^ 2 / 2 + 4 * (π / N) ^ 3 / 6)

/-- Step 7 in the named form. -/
theorem abs_log_kashaevProd_argmax_le {N : ℕ} (hN : 6 ≤ N) :
    |Real.log (kashaevProd N (5 * N / 6)) - peakLogMain N| ≤ peakLogErr N :=
  log_kashaevProd_argmax hN


end QOU.Knot.FigureEightVolume
