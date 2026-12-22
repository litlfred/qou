import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.OneKronΒmat

/-!
# `Hexagon`, step 13 of 14: `hexagon_fwd_mat`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hexagon_fwd_mat
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Forward

variable (X Y Z : Obj)

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

/-- **The forward hexagon for `D_ℏ`** (matrix form). -/
theorem hexagon_fwd_mat :
    αmat Ψ hc Y Z X * (βmat c X (tensor Y Z) * αmat Ψ hc X Y Z) =
      kron (1 : EndL (Leaves Y)) (βmat c X Z) *
        (αmat Ψ hc Y X Z * kron (βmat c X Y) (1 : EndL (Leaves Z))) := by
  have hL : αmat Ψ hc Y Z X * (βmat c X (tensor Y Z) * αmat Ψ hc X Y Z) =
      reidx ((eTop X Y Z).trans (assocLegs Y Z X)) *
        (Φt Ψ hc (blkY X Y Z) (blkZ X Y Z) (blkX X Y Z) (blkZ X Y Z) *
          expi (c • tsl (blkX X Y Z) (blkY X Y Z ∪ blkZ X Y Z)) *
          Φt Ψ hc (blkX X Y Z) (blkY X Y Z) (blkY X Y Z) (blkZ X Y Z)) := by
    rw [βmat, αmat, αmat]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (expi _) (reidx (assocLegs X Y Z)), expi_tsl_mul_reidx, fwd1, fwd2]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (swapLegs _ _)) (reidx (assocLegs X Y Z)), reidx_mul,
      show (assocLegs X Y Z).trans (swapLegs X (tensor Y Z)) = eTop X Y Z from rfl,
      ΦB_eq_Φt, ΦB_eq_Φt, ← Matrix.mul_assoc (Φt Ψ hc _ _ _ _) (reidx (eTop X Y Z)), Φt_mul_reidx,
      fwd3X, fwd3Y, fwd3Z]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (assocLegs Y Z X)) (reidx (eTop X Y Z)), reidx_mul,
      Φt_congr Ψ hc rfl (tB_comm (blkZ X Y Z) (blkX X Y Z))]
  have hR : kron (1 : EndL (Leaves Y)) (βmat c X Z) *
        (αmat Ψ hc Y X Z * kron (βmat c X Y) (1 : EndL (Leaves Z))) =
      reidx (((eA X Y Z).trans (assocLegs Y X Z)).trans
        (Equiv.sumCongr (Equiv.refl _) (swapLegs X Z))) *
        (expi (c • tsl (blkX X Y Z) (blkZ X Y Z)) *
          Φt Ψ hc (blkX X Y Z) (blkY X Y Z) (blkX X Y Z) (blkZ X Y Z) *
          expi (c • tsl (blkX X Y Z) (blkY X Y Z))) := by
    rw [kron_βmat_one, one_kron_βmat, fwd4L, fwd4R,
      show Equiv.sumCongr (swapLegs X Y) (Equiv.refl (Leaves Z)) = eA X Y Z from rfl, αmat,
      ΦB_eq_Φt]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (Φt Ψ hc _ _ _ _) (reidx (eA X Y Z)), Φt_mul_reidx, fwd5X, fwd5Y, fwd5Z]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (assocLegs Y X Z)) (reidx (eA X Y Z)), reidx_mul]
    rw [← Matrix.mul_assoc (expi _) (reidx ((eA X Y Z).trans (assocLegs Y X Z))),
      expi_tsl_mul_reidx, fwd6L, fwd6R]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (reidx (Equiv.sumCongr _ _)) (reidx ((eA X Y Z).trans _)), reidx_mul,
      Φt_congr Ψ hc (tB_comm (blkY X Y Z) (blkX X Y Z)) rfl]
  rw [hL, hR, legs_hexagon_fwd,
    hexagon_sl Ψ hc (disj_blkXY X Y Z) (disj_blkXZ X Y Z) (disj_blkYZ X Y Z)]

end Forward

end QOU.KZ.Drinfeld
