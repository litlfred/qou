import QOU.MassTheory.ChainTraceFactor
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import QOU.Core.ChainTraceFactorRealAlgebra
import BraidKnotOctonion.BorromeanMarkovTrace
import Mathlib.Tactic
import QOU.Core.IntraOrderingInvarianceAlgebra

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.IntraOrderingInvariance`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.IntraOrderingInvariance`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Mass.IntraOrdering

open QOU.Mass.ChainTraceFactor QOU.BraidsAndKnots

/-! ## The difference route can, and the scaling is exact -/
/-! ## The two confinement words are different objects

`tr₂(σᵏ) = w₊ qᵏ + w₋ (−q⁻¹)ᵏ`, the level-2 Wenzl expectation of the block eigenvalues.
The grouped word `σ₀³σ₁⁻³` has each generator's letters contiguous, so its trace is the
per-generator product `tr₂(σ³) · tr₂(σ⁻³)`. The interleaved word `(σ₀σ₁⁻¹)³` does not,
and its trace is the Borromean closed form. -/
/-- `tr₂(σ³) = w₊ q³ + w₋ (−q⁻¹)³`. -/
noncomputable def twoStrandCube (q : ℝ) : ℝ := wPlus q * q ^ 3 + wMinus q * (-q⁻¹) ^ 3

/-- `tr₂(σ⁻³) = w₊ (q⁻¹)³ + w₋ (−q)³`, the mirror letter. -/
noncomputable def twoStrandCubeInv (q : ℝ) : ℝ :=
  wPlus q * (q⁻¹) ^ 3 + wMinus q * (-q) ^ 3

/-- The **grouped** confinement value: the per-generator product, which is what a
word with each generator's letters contiguous contributes. -/
noncomputable def groupedConfinement (q : ℝ) : ℝ := twoStrandCube q * twoStrandCubeInv q

/-- The **interleaved** confinement value: `|tr_M(β_Bor)|`, the closed form
`(4 + h² − 3h⁴ − h⁶)/(h² + 4)` in `h = q − q⁻¹`. -/
noncomputable def borromeanConfinement (q : ℝ) : ℝ :=
  trM_borromean_num (heckeH q) / trM_borromean_den (heckeH q)

theorem heckeH_at_one : heckeH (1 : ℝ) = 0 := by
  unfold heckeH QOU.Core.QStep.stepTwo; norm_num

theorem trM_borromean_den_pos_real (h : ℝ) : (0 : ℝ) < trM_borromean_den h := by
  unfold trM_borromean_den; positivity

/-- At the undeformed point `q = 1` the Borromean factor is `1`. -/
theorem borromeanConfinement_at_one : borromeanConfinement 1 = 1 := by
  unfold borromeanConfinement trM_borromean_num trM_borromean_den
  rw [heckeH_at_one]
  norm_num

theorem wPlus_at_one : wPlus (1 : ℝ) = 3 / 4 := by
  unfold wPlus qint3; norm_num

theorem wMinus_at_one : wMinus (1 : ℝ) = 1 / 4 := by
  unfold wMinus qint3; norm_num

/-- At `q = 1` the grouped per-generator product is `1/4`: each factor is
`3/4 − 1/4 = 1/2`. -/
theorem groupedConfinement_at_one : groupedConfinement 1 = 1 / 4 := by
  unfold groupedConfinement twoStrandCube twoStrandCubeInv
  rw [wPlus_at_one, wMinus_at_one]
  norm_num

/-- **The grouped word is not `β_Bor`.** They already disagree at `q = 1`, where both
are elementary — `1/4` against `1` — so the `82 %` gap measured at `q₀` is not a
deformation artefact but a difference of objects. -/
theorem grouped_ne_borromean_at_one :
    groupedConfinement 1 ≠ borromeanConfinement 1 := by
  rw [groupedConfinement_at_one, borromeanConfinement_at_one]
  norm_num

/-- As functions of `q`. -/
theorem grouped_ne_borromean : groupedConfinement ≠ borromeanConfinement := by
  intro hEq
  exact grouped_ne_borromean_at_one (congrFun hEq 1)

/-- The per-generator form is what the *grouped* assembly computes, by definition.
Stated so the contrast with `grouped_ne_borromean` is explicit: the identity
`tr_M = ∏_gen tr₂` holds for the word whose generators are contiguous, and the
interleaved word does not satisfy it. -/
theorem perGeneratorProduct_eq_grouped (q : ℝ) :
    twoStrandCube q * twoStrandCubeInv q = groupedConfinement q := rfl

end QOU.Mass.IntraOrdering

