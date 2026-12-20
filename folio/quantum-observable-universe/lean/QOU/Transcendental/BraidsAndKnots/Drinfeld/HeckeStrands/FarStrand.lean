import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands.BraidStrand
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `far_strand`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **Far commutation on every `V^{⊗n}`.** -/
theorem far_strand (n i j : ℕ) (hij : i + 2 ≤ j) (hj : j + 1 < n) :
    strand (Vd Ψ c) (gDH Ψ c) n i ≫ strand (Vd Ψ c) (gDH Ψ c) n j =
      strand (Vd Ψ c) (gDH Ψ c) n j ≫ strand (Vd Ψ c) (gDH Ψ c) n i :=
  strand_far (gDH Ψ c) n i j hij hj

end QOU.KZ.Drinfeld
end
