import QOU.Transcendental.StandardModel.Su3Su2U1Z6ComplexGroupIso

/-! Chain step of `QOU.Transcendental.StandardModel.Su3Su2U1Z6ComplexGroupIso`: `natCard_ker_smCoverHom`. Statement and proof unchanged. -/

namespace QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant
open Matrix
section BaezHuertaGroupIso

/-- Exact cardinality of `ker smCoverHom` is `6`. -/
theorem natCard_ker_smCoverHom : Nat.card ↥smCoverHom.ker = 6 := by
  rw [Nat.card_congr kerSmCoverEquivZMod6.toEquiv, Nat.card_congr Multiplicative.toAdd]
  exact Nat.card_zmod 6

end BaezHuertaGroupIso
end QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant
