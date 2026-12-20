import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.TwistV
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Linear
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Duals
import QOU.Transcendental.BraidsAndKnots.Drinfeld.BraidingVV
import BraidKnotOctonion.RibbonHeckeDimension
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.AVEq
import QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH.HeckeDH

/-!
# `RibbonDH`, step 11 of 11: `qDim_V_eq_qint_two`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.RibbonDH` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 qDim_V_eq_qint_two
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open QOU.KZ.DrinfeldAssociator CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
section Dimension
open QOU.MathlibExt _root_.MathlibExt BraidedCategory
variable (Ψ : Associator.{0}) (c : ℂ)
variable [hc : Fact (Transcendental ℚ c)]

/-- **S6: `dim_q V = [2]_q` in `D_ℏ`.** For `ℏ` transcendental and any associator `Ψ`, the ribbon
quantum dimension of `V = ℂ²` in the Drinfeld category is `q + q⁻¹` with `q = e^{iπℏ}`. -/
theorem qDim_V_eq_qint_two :
    qDimTwistedWith (Vd Ψ c) (Vd Ψ c)ᘁ = (qV c + (qV c)⁻¹) • 𝟙 (𝟙_ (DH Ψ c)) := by
  have hd := end_unit_eq Ψ c (qDimTwistedWith (Vd Ψ c) (Vd Ψ c)ᘁ)
  set d := (qDimTwistedWith (Vd Ψ c) (Vd Ψ c)ᘁ).1 default default
  have hs := sV_ne_zero c
  have ha : aV c ≠ 0 := by rw [aV_eq]; exact pow_ne_zero 3 hs
  have h := ribbon_hecke_dimension_scaled (Vd Ψ c) (sV c) (qV c) (aV c) d ha (hecke_DH Ψ c)
    (twist_V Ψ c) hd
  have h0 : (qV c - (qV c)⁻¹) * d - (sV c * aV c - (sV c)⁻¹ * (aV c)⁻¹) = 0 := by
    have h' := sub_eq_zero.mpr h
    rw [← sub_smul] at h'
    exact (smul_eq_zero.mp h').resolve_right (id_V_ne_zero Ψ c)
  have hq := qV_sub_inv_ne_zero c hc.out
  have hdq : d = qV c + (qV c)⁻¹ := by
    apply mul_left_cancel₀ hq
    rw [aV_eq] at h0
    rw [qV_eq] at h0 ⊢
    field_simp at h0 ⊢
    linear_combination h0
  rw [hd, hdq]

end Dimension

end QOU.KZ.Drinfeld

end
