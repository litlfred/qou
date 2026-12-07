import QOU.MassTheory.GammaGammaSelectionTen
import QOU.Transcendental.Nuclear.SingleCrossingAlwaysBinds
import QOU.Core.GammaGammaEscapesSingleCrossing

/-!
# Why the γγ-selected bond can unbind: the single-crossing obstruction is vacuous on γγ words: the archimedean step

The algebraic part of this module lives in `QOU.Core.GammaGammaEscapesSingleCrossing` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `unbound_iff_ratio_gt_one` (kept with it, because their statements or proofs are analytic or use it: `bound_iff_ratio_lt_one`, `selected_bond_unbinds_of_ratio_gt_one`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 unbound_iff_ratio_gt_one; the writhe grading is in Core as an integer power of a unit (`writheGrading`), no real exponent
-/

namespace QOU.Mass.GammaGammaEscapesSingleCrossing

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaH6Interface

/-- **The sign law**: with a positive scale `α` and a positive trace ratio `μ`, the
binding `B = −α·log μ` is negative (unbound) exactly when the bond moves the trace
*upward*, `μ > 1`. -/
theorem unbound_iff_ratio_gt_one {α μ : ℝ} (hα : 0 < α) (hμ : 0 < μ) :
    -α * Real.log μ < 0 ↔ 1 < μ := by
  constructor
  · intro hB
    have hlog : 0 < Real.log μ := by nlinarith
    exact (Real.log_pos_iff hμ.le).mp hlog
  · intro h1
    have hlog : 0 < Real.log μ := Real.log_pos h1
    nlinarith

/-- The mirror statement: a ratio below one binds. This is the content
`single_crossing_binds` supplies for a single crossing, stated on the ratio alone. -/
theorem bound_iff_ratio_lt_one {α μ : ℝ} (hα : 0 < α) (hμ : 0 < μ) :
    0 < -α * Real.log μ ↔ μ < 1 := by
  constructor
  · intro hB
    have hlog : Real.log μ < 0 := by nlinarith
    exact (Real.log_neg_iff hμ).mp hlog
  · intro h1
    have hlog : Real.log μ < 0 := Real.log_neg hμ h1
    nlinarith

/-! ## 3. The reconciliation (the writhe grading is in `QOU.Core.GammaGammaEscapesSingleCrossing`) -/

/-- **The reconciliation, on the selected bond.** Given only that the selected
interface bond `G³` moves the diproton trace upward — the one number step 3 measured —
the log law makes the diproton unbound, and the single-crossing obstruction does not
apply: its grading is trivial here (`t3_grading_vacuous_on_gammaGamma`) and its
hypothesis fails (`obstruction_conclusion_false_of_ratio_gt_one`). -/
theorem selected_bond_unbinds_of_ratio_gt_one {α μ : ℝ} (hα : 0 < α) (hμ : 1 < μ) :
    -α * Real.log μ < 0 ∧ ∀ s : ℝˣ, ¬ (μ * (writheGrading s (interfaceBond 3) : ℝ) < 1) := by
  refine ⟨(unbound_iff_ratio_gt_one hα (by linarith)).mpr hμ, fun s => ?_⟩
  exact obstruction_conclusion_false_of_ratio_gt_one (interfaceBond_gammaGamma 3) hμ s

end QOU.Mass.GammaGammaEscapesSingleCrossing
