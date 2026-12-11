import QOU.Transcendental.MassTheory.MassDerivationReal.SqrtSubstrateQGt

/-!
# `MassDerivationReal`, step 2 of 3: `sqrt_substrate_q_lt`

Split from `QOU.Transcendental.MassTheory.MassDerivationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MassDerivationReal.lean`.

Archimedean step: T3 sqrt_substrate_q_lt
-/

namespace QOU.MassDerivation

/-- `Real.sqrt substrate_q < 1.05343`. Proof: `1.05343² ≈
    1.1097148 > 1.1097`, so by monotonicity of `Real.sqrt`.
    (The previous bound `1.05342` was false: `1.05342² ≈ 1.1096937
    < 1.1097`, i.e. `√substrate_q ≈ 1.0534228` exceeds it.) -/
lemma sqrt_substrate_q_lt :
    Real.sqrt substrate_q < 1.05343 := by
  apply QOU.MathlibExt.Real.sqrt_lt_of_lt_sq
  · norm_num
  · unfold substrate_q; norm_num
  · unfold substrate_q
    norm_num

end QOU.MassDerivation
