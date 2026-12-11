import Mathlib.Analysis.SpecialFunctions.Stirling
import QOU.Core.CutLimit

/-!
# The Stirling–Wallis constant as a located cut

The constant `(2π)^{1/2}` that Gauss multiplication and the Stirling asymptotics both need.
Mathlib's `Stirling.stirlingSeq n = n! / (√(2n) (n/e)^n)` is antitone on `n ≥ 1`, bounded below by
`√π` (`sqrt_pi_le_stirlingSeq`) and tends to `√π` (`tendsto_stirlingSeq_sqrt_pi`, by the second
Wallis limit). Read as a cut: the sequence `log stirlingSeq (n+1)` converges, as a located cut, to
`½ log π`.

Equivalently `n! ~ √(2π n) (n/e)^n`, so `log n! − (n + ½) log n + n → ½ log (2π)`; the
Gauss-multiplication constant `(n−1)/2 · log (2π)` is `(n−1)` copies of this.

Literature: Stirling (1730), Wallis (1656); Mathlib `Mathlib/Analysis/SpecialFunctions/Stirling`.
Archimedean step: T2 `stirling_constant_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.StirlingWallisCut

open Filter Topology QOU.Core.CutLimit

/-- **The Stirling–Wallis constant as a located cut:** `log (stirlingSeq (n+1)) → ½ log π`. -/
theorem stirling_constant_convergesTo :
    ConvergesTo (fun n : ℕ => Real.log (Stirling.stirlingSeq (n + 1))) (Real.log Real.pi / 2) := by
  have h : Tendsto (fun n : ℕ => Real.log (Stirling.stirlingSeq (n + 1))) atTop
      (𝓝 (Real.log (√Real.pi))) :=
    ((Real.continuousAt_log (Real.sqrt_pos.2 Real.pi_pos).ne').tendsto.comp
      ((tendsto_add_atTop_iff_nat 1).2 Stirling.tendsto_stirlingSeq_sqrt_pi))
  rw [Real.log_sqrt Real.pi_pos.le] at h
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h ε hε
  exact ⟨N, fun n hn => by simpa [Real.dist_eq] using hN n hn⟩

end QOU.Transcendental.Zeta.StirlingWallisCut
