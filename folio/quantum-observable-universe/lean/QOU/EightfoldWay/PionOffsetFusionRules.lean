import QOU.EightfoldWay.MesonQQbarChannelNotThreeFour
import Mathlib.Tactic.NormNum

/-!
# No pion-normalised fusion rule gives `m_K²/m_π² = [3]_q[4]_q`

Preregistered in `computations/eightfold_way/PREREGISTRATION_pion_offset_fusion_rules.md`.
A rule `m_X²/m_π² = F(h_π, h_X)` must give `1` for the pion itself: `F(h, h) = 1`. The fused
product `[a][b]` fails this (`KaonChannelRangeFromStrands.fuseWithPion_pion_ne_one`). The five
canonical fusion rules below satisfy it by construction, since each is a Clebsch–Gordan quantity
of `V_a ⊗ V_b` divided by the same quantity at `b = a`. None gives `[3][4]` at
`(a, b) = (3, 4)`. Each statement is cleared of denominators and refuted at `t = 2` (`q = 1`):

1. total, normalised, `[b]/[a]`: `4/3`, not `12`;
2. lowest channel `[b − a + 1]`: `2`;
3. highest channel, normalised, `[a + b − 1]/[2a − 1]`: `6/5`;
4. lowest times highest, normalised, `[b − a + 1][a + b − 1]/[2a − 1]`: `12/5`;
5. channel count, normalised, `min(a, b)/a`: `1`.

So no derived offset at the pion makes the fusion reading give `[3][4]`. Choosing a weight per
channel to reach it would be a fit, which is excluded. Scope (a); no measured value enters.
-/

namespace QOU.EightfoldWay.PionOffsetFusionRules

open QOU.EightfoldWay.MesonFusionReadingNotSelected
open QOU.EightfoldWay.MesonQQbarChannelNotThreeFour (qn_two)

/-- Rule 1: `[4] = [3]·[3][4]` is not an identity. -/
theorem rule_total_ne : ¬ ∀ t : ℤ, qn t 4 = qn t 3 * (qn t 3 * qn t 4) := by
  intro h; have h2 := h 2; simp only [qn_two] at h2; norm_num at h2

/-- Rule 2: `[2] = [3][4]` is not an identity. -/
theorem rule_lowest_ne : ¬ ∀ t : ℤ, qn t 2 = qn t 3 * qn t 4 := by
  intro h; have h2 := h 2; simp only [qn_two] at h2; norm_num at h2

/-- Rule 3: `[6] = [5]·[3][4]` is not an identity. -/
theorem rule_highest_ne : ¬ ∀ t : ℤ, qn t 6 = qn t 5 * (qn t 3 * qn t 4) := by
  intro h; have h2 := h 2; simp only [qn_two] at h2; norm_num at h2

/-- Rule 4: `[2][6] = [5]·[3][4]` is not an identity. -/
theorem rule_lowest_highest_ne :
    ¬ ∀ t : ℤ, qn t 2 * qn t 6 = qn t 5 * (qn t 3 * qn t 4) := by
  intro h; have h2 := h 2; simp only [qn_two] at h2; norm_num at h2

/-- Rule 5: the normalised channel count `min(3,4)/3 = 1` is not `[3][4]` at `q = 1`. -/
theorem rule_count_ne : ((min 3 4 : ℕ) : ℤ) ≠ 3 * (qn 2 3 * qn 2 4) := by
  simp only [qn_two]; norm_num

end QOU.EightfoldWay.PionOffsetFusionRules
