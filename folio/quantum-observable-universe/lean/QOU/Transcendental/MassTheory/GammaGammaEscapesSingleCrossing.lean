import QOU.MassTheory.GammaGammaSelectionTen
import QOU.Transcendental.Nuclear.SingleCrossingAlwaysBinds
import QOU.Core.GammaGammaEscapesSingleCrossing

/-!
# Why the γγ-selected bond can unbind: the single-crossing obstruction is vacuous on γγ words: the archimedean step

The algebraic part of this module lives in `QOU.Core.GammaGammaEscapesSingleCrossing` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `unbound_iff_ratio_gt_one` (kept with it, because their statements or proofs are analytic or use it: `bound_iff_ratio_lt_one`, `selected_bond_unbinds_of_ratio_gt_one`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 unbound_iff_ratio_gt_one; the real-exponent writhe grading (`writheExponent`, `Real.rpow_zero`) and its consequences moved here from Core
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

/-! ## 2. The writhe grading is identically trivial on γγ words -/

/-- The writhe grading exponent `e = writhe w / 2` of the `T₃` normalisation. -/
noncomputable def writheExponent (w : Word) : ℝ := (writhe w : ℝ) / 2

/-- **Every γγ word has grading exponent `0`** — immediate from `writhe_eq_zero`. -/
theorem writheExponent_eq_zero_of_gammaGamma {w : Word} (h : GammaGammaWord w) :
    writheExponent w = 0 := by
  unfold writheExponent
  rw [writhe_eq_zero h]
  norm_num

/-- **The writhe normalisation factor is exactly `1` on a γγ word**, for any base. -/
theorem writhe_normalisation_eq_one_of_gammaGamma {w : Word} (h : GammaGammaWord w) (c : ℝ) :
    c ^ writheExponent w = 1 := by
  rw [writheExponent_eq_zero_of_gammaGamma h, Real.rpow_zero]

/-- **The `T₃` / writhe grading is VACUOUS on a γγ word**: it multiplies the channel
scalar by exactly `1`, so it can neither bind harder nor unbind. This is why the
`t3_grading_cannot_unbind_pp` obstruction has no purchase on a γγ-selected bond — not
because the bond defeats it, but because the grading it argues about is trivial there. -/
theorem t3_grading_vacuous_on_gammaGamma {w : Word} (h : GammaGammaWord w) (μ c : ℝ) :
    μ * c ^ writheExponent w = μ := by
  rw [writhe_normalisation_eq_one_of_gammaGamma h c, mul_one]

/-! ## 3. The sign law, and why the obstruction's hypothesis is essential -/

/-- **The obstruction's `μ < 1` hypothesis is essential, not decorative.** For a channel
scalar above one, carried through a writhe-`0` (γγ) grading, the conclusion of
`nonneg_writhe_cannot_unbind` is FALSE — so a bond whose trace ratio exceeds one is
genuinely outside that theorem's scope rather than an unproved case of it. -/
theorem obstruction_conclusion_false_of_ratio_gt_one {w : Word} (h : GammaGammaWord w)
    {μ c : ℝ} (hμ : 1 < μ) : ¬ (μ * c ^ writheExponent w < 1) := by
  rw [t3_grading_vacuous_on_gammaGamma h μ c]
  exact not_lt.mpr hμ.le

/-- **The reconciliation, on the selected bond.** Given only that the selected
interface bond `G³` moves the diproton trace upward — the one number step 3 measured —
the log law makes the diproton unbound, and the single-crossing obstruction does not
apply: its grading is trivial here (`t3_grading_vacuous_on_gammaGamma`) and its
hypothesis fails (`obstruction_conclusion_false_of_ratio_gt_one`). -/
theorem selected_bond_unbinds_of_ratio_gt_one {α μ : ℝ} (hα : 0 < α) (hμ : 1 < μ) :
    -α * Real.log μ < 0 ∧ ∀ c : ℝ, ¬ (μ * c ^ writheExponent (interfaceBond 3) < 1) := by
  refine ⟨(unbound_iff_ratio_gt_one hα (by linarith)).mpr hμ, fun c => ?_⟩
  exact obstruction_conclusion_false_of_ratio_gt_one (interfaceBond_gammaGamma 3) hμ

end QOU.Mass.GammaGammaEscapesSingleCrossing
