import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn.ClausenTwoEqHorn
import QOU.Transcendental.MathlibExt.Polylog.ClausenHorn
import Mathlib.Analysis.SpecialFunctions.Trigonometric.EulerSineProd
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.NumberTheory.LSeries.RiemannZeta
import QOU.Transcendental.MathlibExt.Polylog.Clausen
import QOU.Transcendental.MathlibExt.Polylog.Clausen.Cl2PiDivTwoEqCatalanSeries
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# `ClausenHorn`, step 8 of 11: `clausenTwo_le_horn_partial_add`

Split from `QOU.Transcendental.MathlibExt.Polylog.ClausenHorn` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ClausenHorn.lean`, which holds step 1.

Archimedean step: T2 clausenTwo_le_horn_partial_add
-/

namespace Polylog.ClausenHorn
open Real Set Filter Topology
open scoped Nat

/-- **Upper bound (geometric tail).** For `0 < θ < 2π` and every `N`,
`Cl₂(θ) ≤ θ − θ log θ + Σ_{n=1}^{N} ζ(2n) θ^{2n+1}/(n(2n+1)(2π)^{2n})
  + ζ(2N+2) θ^{2N+3} / ((N+1)(2N+3)(2π)^{2N+2} (1 − (θ/2π)²))`:
the tail is dominated by a geometric series of ratio `(θ/2π)²`. -/
theorem clausenTwo_le_horn_partial_add {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) (N : ℕ) :
    Clausen.clausenTwo θ ≤
      θ - θ * Real.log θ +
        ∑ n ∈ Finset.range (N + 1),
          zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) +
        zetaR (2 * (N + 1)) * θ ^ (2 * N + 3) /
          ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - (θ / (2 * π)) ^ 2)) := by
  set f : ℕ → ℝ := fun n =>
    zetaR (2 * n) * θ ^ (2 * n + 1) / (n * (2 * n + 1) * (2 * π) ^ (2 * n)) with hf
  have H := hasSum_clausenTwo_horn h0 h2
  have Ht := (hasSum_nat_add_iff' (N + 1)).2 H
  set q : ℝ := (θ / (2 * π)) ^ 2 with hq
  have hq0 : 0 ≤ q := sq_nonneg _
  have hq1 : q < 1 := by
    rw [hq, sq_lt_one_iff_abs_lt_one, abs_of_pos (by positivity), div_lt_one (by positivity)]
    exact h2
  set K : ℝ := θ ^ (2 * N + 3) / (2 * π) ^ (2 * (N + 1)) with hK
  have hK0 : 0 ≤ K := by positivity
  set c : ℝ := zetaR (2 * (N + 1)) / ((N + 1) * (2 * N + 3)) with hc
  have hg := (hasSum_geometric_of_lt_one hq0 hq1).mul_left (c * K)
  have hterm : ∀ j : ℕ, f (j + (N + 1)) ≤ c * K * q ^ j := by
    intro j
    have hπ : (0 : ℝ) < 2 * π := by positivity
    have hfj : f (j + (N + 1)) =
        zetaR (2 * (j + (N + 1))) / (((j + (N + 1) : ℕ) : ℝ) * (2 * ((j + (N + 1) : ℕ) : ℝ) + 1))
          * K * q ^ j := by
      simp only [hf, hK, hq]
      rw [div_pow]
      have e1 : θ ^ (2 * (j + (N + 1)) + 1) = θ ^ (2 * N + 3) * θ ^ (2 * j) := by
        rw [← pow_add]; congr 1; ring
      have e2 : (2 * π) ^ (2 * (j + (N + 1))) = (2 * π) ^ (2 * (N + 1)) * (2 * π) ^ (2 * j) := by
        rw [← pow_add]; congr 1; ring
      rw [e1, e2, div_pow (θ ^ 2), ← pow_mul, ← pow_mul]
      have : (0 : ℝ) < ((j + (N + 1) : ℕ) : ℝ) := by positivity
      field_simp
    rw [hfj]
    gcongr
    · exact div_le_div₀ (zetaR_nonneg _) (zetaR_le_of_le (by omega) (by omega))
        (by positivity) (by push_cast; nlinarith)
  have hle := hasSum_le hterm Ht hg
  have hval : c * K * (1 - q)⁻¹ = zetaR (2 * (N + 1)) * θ ^ (2 * N + 3) /
      ((N + 1) * (2 * N + 3) * (2 * π) ^ (2 * (N + 1)) * (1 - q)) := by
    have : (1 : ℝ) - q ≠ 0 := by linarith
    simp only [hc, hK]
    field_simp
  rw [hval] at hle
  have := H.tsum_eq
  linarith

end Polylog.ClausenHorn
