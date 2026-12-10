import QOU.MassTheory.MassDerivation
import QOU.Transcendental.RpowSqrtHelpers

/-!
# `MassDerivationReal`, step 1 of 3: `sqrt_substrate_q_gt`

Split from `QOU.Transcendental.MassTheory.MassDerivationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassDerivationReal.lean`.

Archimedean step: T3 sqrt_substrate_q_gt
-/

namespace QOU.MassDerivation

/-! ### Substrate-`q` `Real.sqrt` bracket

The numerical witness `1.05341 < Real.sqrt substrate_q < 1.05343`
discharges the half-denominator
`Real.sqrt substrate_q + 1 / Real.sqrt substrate_q ≈ 2.00228`
required by every QOU pair-skein bound. -/

/-- `Real.sqrt substrate_q > 1.05341`. Proof: `1.05341² ≈
    1.10967 < 1.1097`, so by monotonicity of `Real.sqrt`. -/
lemma sqrt_substrate_q_gt :
    (1.05341 : ℝ) < Real.sqrt substrate_q := by
  apply QOU.MathlibExt.Real.lt_sqrt_of_sq_lt
  · norm_num
  · unfold substrate_q
    norm_num

end QOU.MassDerivation
