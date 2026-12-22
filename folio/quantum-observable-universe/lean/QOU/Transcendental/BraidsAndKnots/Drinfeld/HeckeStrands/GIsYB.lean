import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `g_isYB`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- `g` satisfies the three-strand (Yang–Baxter) relation. -/
theorem g_isYB : IsYB (gDH Ψ c) :=
  isYB_smul (isYB_braiding (Vd Ψ c)) (sV c)

end QOU.KZ.Drinfeld
end
