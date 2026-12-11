import QOU.EightfoldWay.MesonFusionReadingNotSelected
import QOU.EightfoldWay.MesonQQbarChannelNotThreeFour
import Mathlib.Tactic.NormNum

/-!
# The `[2]` to `[6]` channel range of the kaon follows from the strand words

`StrangeFusionPairSelectionAndDashenShift` (main) characterises `(3, 4)` as the unique pair
`1 ≤ a < b` whose `U_q(sl₂)` Clebsch–Gordan range `[b − a + 1], …, [a + b − 1]` starts at the
fundamental `[2]` (its premise S1) and ends at the pion crossing count `[6]` (premise S2). Its
premise S3 reads the pair as the half-sums of the clasp words `π = (3, 3)`, `K = (3, 5)`
(owner tap 2026-12-05, "Define K and π from strands").

This file derives S1 and S2 from the strand words, and checks the step from fusion to mass.

* `range_conditions_equiv`: for clasp words `π = (n₁, n_π)` and `K = (n₁, n_K)` with half-sums
  `h_π`, `h_K`, the three conditions *bottom channel is `[2]`*, *top channel is the pion's crossing
  count `n₁ + n_π`*, and *`n_K = n_π + 2`* are equivalent. So S1 and S2 are one condition.
* `kaon_pion_range`: the corpus words satisfy it, so the range `[2] … [6]` is derived from the
  strand definitions, not assumed.

The fusion-to-mass step is not derived. Reading `m_X²/m_π²` as the fused dimension
`[h_π][h_X]` (`fuseWithPion`) or `[h_X][h_X − 1]` (`fuseWithPredecessor`) does not return `1` for
the pion itself (`fuseWithPion_pion_ne_one`: `9` at `q = 1`; `fuseWithPredecessor_pion_ne_one`:
`6`). Normalising the first reading by its pion value gives `[h_K]/[h_π] = [4]/[3]`, which is not
`[3][4]` (`normalised_ratio_ne_three_four`: `4 ≠ 36` at `q = 1`, cleared). So the `[3][4]`
value needs an unnormalised fusion-to-mass rule, and that rule is the remaining selection.
Scope (a); only values at `q = 1` are used, no measured number enters.
-/

namespace QOU.EightfoldWay.KaonChannelRangeFromStrands

open QOU.EightfoldWay.MesonFusionReadingNotSelected
open QOU.EightfoldWay.MesonQQbarChannelNotThreeFour (qn_two)

/-- **S1 and S2 are one condition.** For half-sums `h_π ≤ h_K` with `1 ≤ h_π`, where
`2h_π = n₁ + n_π` and `2h_K = n₁ + n_K`: the bottom channel is `[2]` iff the top channel is the
pion crossing count iff `n_K = n_π + 2`. -/
theorem range_conditions_equiv (n₁ nπ nK hπ hK : ℕ) (hπdef : 2 * hπ = n₁ + nπ)
    (hKdef : 2 * hK = n₁ + nK) (h1 : 1 ≤ hπ) (hle : hπ ≤ hK) :
    (hK - hπ + 1 = 2 ↔ hπ + hK - 1 = n₁ + nπ) ∧ (hK - hπ + 1 = 2 ↔ nK = nπ + 2) := by
  constructor <;> constructor <;> intro h <;> omega

/-- **The corpus words give the range `[2] … [6]`.** With `π = (3, 3)` and `K = (3, 5)`:
half-sums `3` and `4`, bottom channel `[2]`, top channel `[6] = [3 + 3]`. -/
theorem kaon_pion_range :
    (3 + 3) / 2 = 3 ∧ (3 + 5) / 2 = 4 ∧ 4 - 3 + 1 = 2 ∧ 3 + 4 - 1 = 3 + 3 := by
  decide

/-- The pion-anchored fusion reading does not give `1` for the pion itself. -/
theorem fuseWithPion_pion_ne_one : ¬ ∀ t : ℤ, fuseWithPion t 3 = 1 := by
  intro h
  have h2 := h 2
  simp only [fuseWithPion, qn_two] at h2
  norm_num at h2

/-- The predecessor fusion reading does not give `1` for the pion itself. -/
theorem fuseWithPredecessor_pion_ne_one : ¬ ∀ t : ℤ, fuseWithPredecessor t 3 = 1 := by
  intro h
  have h2 := h 2
  simp only [fuseWithPredecessor, qn_two] at h2
  norm_num at h2

/-- **Normalised by the pion, the fused ratio is `[4]/[3]`, not `[3][4]`** (cleared:
`[4] ≠ [3]·[3][4]`). -/
theorem normalised_ratio_ne_three_four :
    ¬ ∀ t : ℤ, qn t 4 = qn t 3 * (qn t 3 * qn t 4) := by
  intro h
  have h2 := h 2
  simp only [qn_two] at h2
  norm_num at h2

end QOU.EightfoldWay.KaonChannelRangeFromStrands
