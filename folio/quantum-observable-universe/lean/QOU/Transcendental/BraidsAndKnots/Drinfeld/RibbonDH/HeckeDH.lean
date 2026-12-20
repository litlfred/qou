import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.AVEq
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `RibbonDH`, step 5 of 11: `hecke_DH`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hecke_DH
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)

/-- `V` as an object of `D_ℏ`. -/
def Vd : DH Ψ c := Obj.V

variable [hc : Fact (Transcendental ℚ c)]

/-- **The Hecke skein relation in `D_ℏ`**: `s·β_{V,V} − s⁻¹·β_{V,V}⁻¹ = (q − q⁻¹)·𝟙`,
`s = e^{iπℏ/2}`, `q = e^{iπℏ}`. -/
theorem hecke_DH :
    sV c • (β_ (Vd Ψ c) (Vd Ψ c)).hom - (sV c)⁻¹ • (β_ (Vd Ψ c) (Vd Ψ c)).inv
      = (qV c - (qV c)⁻¹) • 𝟙 (Vd Ψ c ⊗ Vd Ψ c) :=
  hom_ext (hecke_mat c)
end Dimension
end QOU.KZ.Drinfeld
end
