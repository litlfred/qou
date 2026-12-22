import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands.HeckeStrand
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `braid_strand`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **Braid relation on every `V^{⊗n}`.** -/
theorem braid_strand (n i : ℕ) (h : i + 2 < n) :
    strand (Vd Ψ c) (gDH Ψ c) n i ≫ strand (Vd Ψ c) (gDH Ψ c) n (i + 1) ≫ strand (Vd Ψ c) (gDH Ψ c) n i =
      strand (Vd Ψ c) (gDH Ψ c) n (i + 1) ≫ strand (Vd Ψ c) (gDH Ψ c) n i ≫
        strand (Vd Ψ c) (gDH Ψ c) n (i + 1) :=
  strand_braid (gDH Ψ c) (g_isYB Ψ c) n i h

end QOU.KZ.Drinfeld
end
