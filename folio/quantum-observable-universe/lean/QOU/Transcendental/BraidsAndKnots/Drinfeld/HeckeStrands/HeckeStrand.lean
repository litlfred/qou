import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands.GIsYB
import QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.Drinfeld.HeckeStrands`: `hecke_strand`. Statement and proof unchanged. -/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory QOU.Mass.BraidedStrands
variable (Ψ : Associator.{0}) (c : ℂ) [hc : Fact (Transcendental ℚ c)]

/-- **Hecke quadratic on every strand of `V^{⊗n}`.** -/
theorem hecke_strand (n i : ℕ) (h : i + 1 < n) :
    strand (Vd Ψ c) (gDH Ψ c) n i ≫ strand (Vd Ψ c) (gDH Ψ c) n i =
      (qV c - (qV c)⁻¹) • strand (Vd Ψ c) (gDH Ψ c) n i + 𝟙 (tpow (Vd Ψ c) n) :=
  strand_quad (g_quad Ψ c) n i h

end QOU.KZ.Drinfeld
end
