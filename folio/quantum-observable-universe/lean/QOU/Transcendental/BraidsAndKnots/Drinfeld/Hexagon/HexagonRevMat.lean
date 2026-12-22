import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonFwdMat

/-!
# `Hexagon`, step 14 of 14: `hexagon_rev_mat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hexagon_rev_mat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Reverse

variable (X Y Z : Obj)

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

/-- **The reverse hexagon for `D_ℏ`** (matrix form). -/
theorem hexagon_rev_mat :
    αinv Ψ hc Z X Y * (βmat c (tensor X Y) Z * αinv Ψ hc X Y Z) =
      kron (βmat c X Z) (1 : EndL (Leaves Y)) *
        (αinv Ψ hc X Z Y * kron (1 : EndL (Leaves X)) (βmat c Y Z)) := by
  have hL : αinv Ψ hc Z X Y * (βmat c (tensor X Y) Z * αinv Ψ hc X Y Z) =
      reidx (fRev X Y Z) *
        (Φt Ψ hc (R1 X Y Z) (R2 X Y Z) (R3 X Y Z) (R1 X Y Z) *
          expi (c • tsl (R1 X Y Z ∪ R2 X Y Z) (R3 X Y Z)) *
          Φt Ψ hc (R2 X Y Z) (R3 X Y Z) (R1 X Y Z) (R2 X Y Z)) := by
    rw [αinv_eq, αinv_eq, βmat]
    simp only [Matrix.mul_assoc]
    rw [Φt_mul_reidx, Equiv.symm_symm, rv1X, rv1Y, rv1Z]
    rw [← Matrix.mul_assoc (expi _) (reidx (assocLegs X Y Z).symm), expi_tsl_mul_reidx,
      Equiv.symm_symm, rv2L, rv2R]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (swapLegs _ _)) (reidx (assocLegs X Y Z).symm), reidx_mul]
    rw [← Matrix.mul_assoc (reidx (assocLegs Z X Y).symm) (reidx _), reidx_mul,
      show ((assocLegs X Y Z).symm.trans (swapLegs (tensor X Y) Z)).trans
        (assocLegs Z X Y).symm = fRev X Y Z from rfl]
    rw [← Matrix.mul_assoc (Φt Ψ hc _ _ _ _) (reidx (fRev X Y Z)), Φt_mul_reidx, rv3X, rv3Y, rv3Z]
    simp only [Matrix.mul_assoc]
  have hR : kron (βmat c X Z) (1 : EndL (Leaves Y)) *
        (αinv Ψ hc X Z Y * kron (1 : EndL (Leaves X)) (βmat c Y Z)) =
      reidx ((gRev X Y Z).trans (Equiv.sumCongr (swapLegs X Z) (Equiv.refl _))) *
        (expi (c • tsl (R1 X Y Z) (R3 X Y Z)) *
          Φt Ψ hc (R3 X Y Z) (R2 X Y Z) (R1 X Y Z) (R3 X Y Z) *
          expi (c • tsl (R2 X Y Z) (R3 X Y Z))) := by
    rw [kron_βmat_one, one_kron_βmat, αinv_eq]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (assocLegs X Z Y).symm) (reidx _), reidx_mul,
      show (Equiv.sumCongr (Equiv.refl (Leaves X)) (swapLegs Y Z)).trans (assocLegs X Z Y).symm =
        gRev X Y Z from rfl]
    rw [← Matrix.mul_assoc (Φt Ψ hc _ _ _ _) (reidx (gRev X Y Z)), Φt_mul_reidx, rv4X, rv4Y, rv4Z]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (expi _) (reidx (gRev X Y Z)), expi_tsl_mul_reidx, rv5L, rv5R]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (Equiv.sumCongr _ _)) (reidx (gRev X Y Z)), reidx_mul]
    rfl
  have H := hexagon_sl Ψ hc (dR23 X Y Z).symm (dR13 X Y Z).symm (dR12 X Y Z).symm
  have d : Disjoint (R3 X Y Z) (R2 X Y Z ∪ R1 X Y Z) :=
    Finset.disjoint_union_right.2 ⟨(dR23 X Y Z).symm, (dR13 X Y Z).symm⟩
  have h1 : Φt Ψ hc (R2 X Y Z) (R1 X Y Z) (R3 X Y Z) (R1 X Y Z) =
      Φt Ψ hc (R1 X Y Z) (R2 X Y Z) (R3 X Y Z) (R1 X Y Z) := Φt_congr Ψ hc (tB_comm _ _) rfl
  have h2 : Φt Ψ hc (R3 X Y Z) (R2 X Y Z) (R2 X Y Z) (R1 X Y Z) =
      Φt Ψ hc (R2 X Y Z) (R3 X Y Z) (R1 X Y Z) (R2 X Y Z) :=
    Φt_congr Ψ hc (tB_comm _ _) (tB_comm _ _)
  have h3 : Φt Ψ hc (R3 X Y Z) (R2 X Y Z) (R3 X Y Z) (R1 X Y Z) =
      Φt Ψ hc (R3 X Y Z) (R2 X Y Z) (R1 X Y Z) (R3 X Y Z) := Φt_congr Ψ hc rfl (tB_comm _ _)
  rw [h1, h2, h3, tsl_comm d, Finset.union_comm, tsl_comm (dR13 X Y Z).symm,
    tsl_comm (dR23 X Y Z).symm] at H
  rw [hL, hR, legs_hexagon_rev, H]

end Reverse

end QOU.KZ.Drinfeld
