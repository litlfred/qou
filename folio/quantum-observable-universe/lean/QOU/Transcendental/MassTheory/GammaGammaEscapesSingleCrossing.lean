import QOU.Transcendental.MassTheory.GammaGammaEscapesSingleCrossing.BoundIffRatioLtOne

/-!
# Why the γγ-selected bond can unbind: the single-crossing obstruction is vacuous on γγ words: the archimedean step

The algebraic part of this module lives in `QOU.Core.GammaGammaEscapesSingleCrossing` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `unbound_iff_ratio_gt_one` (kept with it, because their statements or proofs are analytic or use it: `bound_iff_ratio_lt_one`, `selected_bond_unbinds_of_ratio_gt_one`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `GammaGammaEscapesSingleCrossing/`, one
archimedean step each (issue #12834).

Archimedean step: T3 selected_bond_unbinds_of_ratio_gt_one
-/

namespace QOU.Mass.GammaGammaEscapesSingleCrossing

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaH6Interface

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
