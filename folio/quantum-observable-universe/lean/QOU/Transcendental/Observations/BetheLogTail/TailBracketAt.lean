import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Transcendental.Observations.BetheLogTail.TailBracket

/-!
# Bethe-log 1S tail bound: `tail_bracket` (Lemma 2 at ρ = (k+1)/(2k))

`tail_bracket_gen` at `k = n + 2`, `K = 2k`, `ρ = (k+1)/(2k)`, the values for which
`(k−1) + (k+1) w = 2k (1 − ρ (1 − w))`.

Archimedean step: T3 tail_bracket
-/

namespace QOU.Observations.BetheLogTail

open intervalIntegral QOU.Core.BetheLogTail

/-- **Lemma 2** at `k = n + 2`, `ρ = (k+1)/(2k)`, `K = 2k`. -/
theorem tail_bracket (n L : ℕ) :
    ∃ E : ℝ,
      (∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w)
          / (((n : ℝ) + 1) + ((n : ℝ) + 3) * w))
        = (1 / (2 * ((n : ℝ) + 2))) * (∑ j ∈ Finset.range L,
            (((n : ℝ) + 3) / (2 * ((n : ℝ) + 2))) ^ j *
              ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (j + 1))
          + E
      ∧ 0 ≤ E
      ∧ E * ((n : ℝ) + 1) ≤ (((n : ℝ) + 3) / (2 * ((n : ℝ) + 2))) ^ L *
            ∫ w in (0:ℝ)..1, w ^ (2 * n + 2) * (1 + w) ^ 2 * (1 - w) ^ (L + 1) :=
  tail_bracket_gen n L _ _ (by positivity) (by positivity) (fun w => by
    have hk : (2 * ((n : ℝ) + 2)) ≠ 0 := by positivity
    field_simp; ring)

end QOU.Observations.BetheLogTail
