import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.QyUtildeSqEqZero
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 10 of 11: `utilde_bracket`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 utilde_bracket
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **Numerical bracket on the radius candidate.** For any `t ∈ (2.16108, 2.16109)` —
in particular for the root `t*` of `P_t` located above — `0.1427 < ũ(t) < 0.1429`.
Numerically `ρ = ũ(t*) = 0.14279999664468968890…`. The bracket places this value
strictly below every other entry of the `|ũ|` singularity inventory (next-nearest
`0.2575`; the fold at `0.4502`), which is what makes it the *dominant* one. -/
theorem utilde_bracket {t : ℝ} (hlo : 216108 / 100000 < t) (hhi : t < 216109 / 100000) :
    1427 / 10000 < utilde t ∧ utilde t < 1429 / 10000 := by
  have ht0 : (0:ℝ) < t := by linarith
  have hs : (0:ℝ) < t ^ 2 - 1 := by nlinarith
  have hSnn : 0 ≤ Real.sqrt (t ^ 2 - 1) := Real.sqrt_nonneg _
  have hSlo : (191579 : ℝ) / 100000 < Real.sqrt (t ^ 2 - 1) := by
    rw [Real.lt_sqrt (by norm_num)]; nlinarith
  have hShi : Real.sqrt (t ^ 2 - 1) < 191581 / 100000 := by
    rw [show (191581 : ℝ) / 100000 = Real.sqrt ((191581 / 100000) ^ 2) by
      rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt hs.le (by nlinarith)
  have hd1 : (16108 : ℝ) / 100000 < t - 2 := by linarith
  have hd2 : t - 2 < 16109 / 100000 := by linarith
  have hprod_lo : (16108 : ℝ) / 100000 * (191579 / 100000) < (t - 2) * Real.sqrt (t ^ 2 - 1) :=
    mul_lt_mul'' hd1 hSlo (by norm_num) (by norm_num)
  have hprod_hi : (t - 2) * Real.sqrt (t ^ 2 - 1) < (16109 : ℝ) / 100000 * (191581 / 100000) :=
    mul_lt_mul'' hd2 hShi (by linarith) hSnn
  constructor
  · rw [utilde, lt_div_iff₀ ht0]; nlinarith
  · rw [utilde, div_lt_iff₀ ht0]; nlinarith

end QOU.QBeta.DLadderRadiusAlgebraicity
