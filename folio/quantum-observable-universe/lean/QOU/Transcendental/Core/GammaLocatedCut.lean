import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import QOU.Core.CutLimit

/-!
# `log Γ` as a located cut, with an explicit rate

Strangler paydown, Hasse and p-adic family. Mathlib's Bohr–Mollerup argument brackets `log Γ x`
by Euler's logarithmic sequence `logGammaSeq x n`: for `0 < x ≤ 1` and `n ≥ 1`

  `logGammaSeq x n ≤ log Γ x ≤ logGammaSeq x n + x (log (n+1) − log n)`,

(`ge_logGammaSeq`, `le_logGammaSeq`, with `log Γ 1 = 0`), and `log (n+1) − log n ≤ 1/n`. So the
sequence is within `1/(n+1)` of `log Γ x` at stage `n` (index `n+1`), which is a located cut by
`convergesTo_of_rate`. The recursion `Γ(x+1) = x Γ(x)` carries the statement to every
`x = y + m`, `y ∈ (0,1]`, by adding the exact finite sum `Σ_{j<m} log (y+j)`.

* `logGamma_shift_convergesTo`: the module's one statement. `m = 0` is the base case
  `0 < y ≤ 1`; the stage-`n` error is `≤ 1/(n+1)`.

Literature: Euler's limit formula; Mathlib `Real.BohrMollerup`. Archimedean step:
T2 QOU.Transcendental.GammaLocatedCut.logGamma_shift_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.GammaLocatedCut

open Real Real.BohrMollerup QOU.Core.CutLimit

/-- **`log Γ (y + m)` is a located cut, by the rate `1/(n+1)`**, for `0 < y ≤ 1` and `m : ℕ`.
The sequence is `Σ_{j<m} log (y+j) + logGammaSeq y (n+1)`; the finite sum is exact (the recursion
`Γ(x+1) = xΓ(x)`), and `m = 0` is Euler's sequence itself. -/
theorem logGamma_shift_convergesTo {y : ℝ} (hy : 0 < y) (hy1 : y ≤ 1) (m : ℕ) :
    ConvergesTo
      (fun n : ℕ => (∑ j ∈ Finset.range m, Real.log (y + j)) + logGammaSeq y (n + 1))
      (Real.log (Real.Gamma (y + m))) := by
  have hconv : ConvexOn ℝ (Set.Ioi 0) (Real.log ∘ Real.Gamma) := convexOn_log_Gamma
  have hfeq : ∀ {t : ℝ}, 0 < t →
      (Real.log ∘ Real.Gamma) (t + 1) = (Real.log ∘ Real.Gamma) t + Real.log t := by
    intro t ht
    simp only [Function.comp_apply]
    rw [Real.Gamma_add_one ht.ne', Real.log_mul ht.ne' (Real.Gamma_pos_of_pos ht).ne']
    ring
  have hrate : ∀ n : ℕ,
      |logGammaSeq y (n + 1) - Real.log (Real.Gamma y)| ≤ 1 / ((n : ℝ) + 1) := by
    intro n
    have hlo := ge_logGammaSeq hconv hfeq hy (Nat.succ_ne_zero n)
    have hhi := le_logGammaSeq hconv hfeq hy hy1 (n + 1)
    simp only [Function.comp_apply, Real.Gamma_one, Real.log_one, zero_add] at hlo hhi
    push_cast at hhi
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have hlog : Real.log ((n : ℝ) + 1 + 1) - Real.log ((n : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) := by
      rw [← Real.log_div (by positivity) hn.ne']
      have := Real.log_le_sub_one_of_pos
        (show 0 < ((n : ℝ) + 1 + 1) / ((n : ℝ) + 1) by positivity)
      have h1 : ((n : ℝ) + 1 + 1) / ((n : ℝ) + 1) - 1 = 1 / ((n : ℝ) + 1) := by
        field_simp; ring
      linarith
    have hnn : 0 ≤ Real.log ((n : ℝ) + 1 + 1) - Real.log ((n : ℝ) + 1) :=
      sub_nonneg.2 (Real.log_le_log hn (by linarith))
    rw [abs_of_nonpos (by linarith)]
    nlinarith
  have hrec : ∀ k : ℕ, Real.log (Real.Gamma (y + k)) =
      (∑ j ∈ Finset.range k, Real.log (y + j)) + Real.log (Real.Gamma y) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hpos : 0 < y + (k : ℝ) := by positivity
      have := hfeq hpos
      simp only [Function.comp_apply] at this
      rw [show y + ((k + 1 : ℕ) : ℝ) = y + k + 1 by push_cast; ring, this, ih,
        Finset.sum_range_succ]
      ring
  refine convergesTo_of_rate (C := 1) fun n => ?_
  rw [hrec m,
    show (∑ j ∈ Finset.range m, Real.log (y + j)) + logGammaSeq y (n + 1) -
      ((∑ j ∈ Finset.range m, Real.log (y + j)) + Real.log (Real.Gamma y)) =
      logGammaSeq y (n + 1) - Real.log (Real.Gamma y) by ring]
  exact hrate n

end QOU.Transcendental.GammaLocatedCut
