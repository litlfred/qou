import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwSubMsTendsto

/-!
# `MobiusRegulator`, step 6 of 7: `bfhwRegulator_sub_msRegulator_eq_neg_four`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MobiusRegulator.lean`.

Archimedean step: T3 bfhwRegulator_sub_msRegulator_eq_neg_four
-/

open Filter Topology intervalIntegral
namespace QOU.MobiusRegulator

/-- **Pointwise BFHW-minus-MS regulator identity at every positive cutoff (`qou-uh5f`).**
For any curve length `l > 0` and cutoff `ε > 0`, `bfhwRegulator ε l - msRegulator ε l = -4`
identically before taking `ε → 0⁺`. -/
theorem bfhwRegulator_sub_msRegulator_eq_neg_four (l ε : ℝ) (hl : 0 < l) (hε : 0 < ε) :
    bfhwRegulator ε l - msRegulator ε l = -4 := by
  unfold bfhwRegulator msRegulator
  rw [bfhw_regularization_integral l ε hl hε]
  ring

end QOU.MobiusRegulator
