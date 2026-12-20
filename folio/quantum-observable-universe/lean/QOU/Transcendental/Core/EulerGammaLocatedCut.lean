import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ClausenPiThirdConvergesTo
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence

/-!
# The Euler–Mascheroni constant as a located cut, with an explicit rate

Owner rulings 2026-11-27 and 2026-11-30 ("push coev"): a transcendental value
defined as a limit is routed through the cut layer by an explicit rate.

`eulerGamma = limUnder (Hₙ − log n)` (`QOU.MassTheory.McSpiritRolenModularResurgence`)
is a limit whose existence is not witnessed. The two Mathlib sequences
`Hₙ − log(n+1) < γ < Hₙ − log n` bracket it, so for `n ≥ 1`

  `0 < (Hₙ − log n) − γ < log(n+1) − log n ≤ 1/n ≤ 2/(n+1)`,

and `n = 0` is covered by `γ < 2/3`. Hence `|aₙ − γ| ≤ 2/(n+1)` and the sequence
cut is located (`eulerGamma_convergesTo`, the module's one statement), modulus
`N > 2/ε`.

Archimedean step: T2 eulerGamma_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.EulerGammaLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut Filter Real

/-- The defining sequence `aₙ = Hₙ − log n`. -/
noncomputable def gammaSeq (n : ℕ) : ℝ :=
  (∑ k ∈ Finset.range n, (1 : ℝ) / (k + 1)) - Real.log n

/-- **`γ` (`eulerGamma`) is a located cut, by the rate `2/(n+1)`.** -/
theorem eulerGamma_convergesTo :
    ConvergesTo gammaSeq QOU.MassTheory.McSpiritRolenModularResurgence.eulerGamma := by
  have hseq : ∀ n, gammaSeq n = (harmonic n : ℝ) - Real.log n := fun n => by
    simp [gammaSeq, harmonic]
  -- `eulerGamma` is Mathlib's `eulerMascheroniConstant`.
  have heq : QOU.MassTheory.McSpiritRolenModularResurgence.eulerGamma
      = eulerMascheroniConstant := by
    have h : Tendsto gammaSeq atTop (nhds eulerMascheroniConstant) := by
      simpa [funext hseq] using tendsto_harmonic_sub_log
    exact h.limUnder_eq
  -- `log(n+1) − log n ≤ 2/(n+1)` for `n ≥ 1`.
  have hlog : ∀ n : ℕ, 1 ≤ n → Real.log ((n : ℝ) + 1) - Real.log n ≤ 2 / ((n : ℝ) + 1) := by
    intro n hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    rw [← Real.log_div (by positivity) hn0.ne']
    have hl := Real.log_le_sub_one_of_pos (show 0 < ((n : ℝ) + 1) / n by positivity)
    have h1 : ((n : ℝ) + 1) / n - 1 = 1 / n := by field_simp; ring
    have h2 : 1 / (n : ℝ) ≤ 2 / ((n : ℝ) + 1) := by
      rw [div_le_div_iff₀ hn0 (by positivity)]
      linarith
    linarith
  rw [heq]
  refine QOU.Core.CutLimit.convergesTo_of_rate (C := 2) fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have h1 := one_half_lt_eulerMascheroniConstant
    have h2 := eulerMascheroniConstant_lt_two_thirds
    simp only [gammaSeq, Finset.range_zero, Finset.sum_empty, Nat.cast_zero, Real.log_zero,
      sub_zero, zero_sub, abs_neg, zero_add]
    rw [abs_of_pos (by linarith)]
    linarith
  · have hlo := eulerMascheroniSeq_lt_eulerMascheroniConstant n
    have hhi := eulerMascheroniConstant_lt_eulerMascheroniSeq' n
    rw [eulerMascheroniSeq', if_neg (Nat.pos_iff_ne_zero.mp hn)] at hhi
    rw [eulerMascheroniSeq] at hlo
    have hrate := hlog n hn
    rw [hseq, abs_of_pos (by linarith)]
    linarith

end QOU.Transcendental.EulerGammaLocatedCut
