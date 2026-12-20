import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.HeckeDH
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `RibbonDH`, step 6 of 11: `end_unit_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 end_unit_eq
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)
variable [hc : Fact (Transcendental ℚ c)]

/-- `End(𝟙) = ℂ`. -/
theorem end_unit_eq (f : (𝟙_ (DH Ψ c)) ⟶ 𝟙_ (DH Ψ c)) :
    f = (f.1 default default) • 𝟙 (𝟙_ (DH Ψ c)) := by
  apply hom_ext
  ext y x
  have hy : y = default := Subsingleton.elim _ _
  have hx : x = default := Subsingleton.elim _ _
  subst hy hx
  erw [smul_val, id_val]
  simp
end Dimension
end QOU.KZ.Drinfeld
end
