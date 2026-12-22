import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon

/-!
# `Hexagon`, step 1 of 14: `hexagon_gl`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hexagon_gl
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Block

variable {L : Type} [Fintype L] [DecidableEq L] (Ψ : Associator.{0}) {c : ℂ}
  (hc : Transcendental ℚ c)

/-- The block hexagon with the `𝔤𝔩₂` residues. -/
theorem hexagon_gl {X1 X2 X3 : Finset L} (d12 : Disjoint X1 X2) (d13 : Disjoint X1 X3)
    (d23 : Disjoint X2 X3) :
    Φt Ψ hc X2 X3 X1 X3 * expi (c • tB ℂ 2 X1 X2 + c • tB ℂ 2 X1 X3) * Φt Ψ hc X1 X2 X2 X3 =
      expi (c • tB ℂ 2 X1 X3) * Φt Ψ hc X1 X2 X1 X3 * expi (c • tB ℂ 2 X1 X2) := by
  have nm := @not_mem_of_disjoint L
  have smc : ∀ {x y : Matrix (L → Fin 2) (L → Fin 2) ℂ}, Commute x y →
      Commute (c • x) (c • y) := fun h => (h.smul_left c).smul_right c
  have cA : Commute (c • tB ℂ 2 X1 X2) (c • tB ℂ 2 X2 X3 + c • tB ℂ 2 X1 X3) := by
    rw [← smul_add, add_comm, ← tB_union_left d12]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [ha, hb])
      (fun a ha b hb => by simp [nm d13 ha, nm d23 hb]))
  have cB : Commute (c • tB ℂ 2 X2 X3) (c • tB ℂ 2 X1 X2 + c • tB ℂ 2 X1 X3) := by
    rw [← smul_add, ← tB_union_right d23]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm d12.symm ha, nm d13.symm hb])
      (fun a ha b hb => by simp [ha, hb]))
  have cC : Commute (c • tB ℂ 2 X1 X3) (c • tB ℂ 2 X1 X2 + c • tB ℂ 2 X2 X3) := by
    rw [← smul_add, tB_comm X1 X2, ← tB_union_right d13]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm d12 ha, nm d23.symm hb])
      (fun a ha b hb => by simp [ha, hb]))
  rw [expi_eq_eπ, expi_eq_eπ, expi_eq_eπ]
  exact Ψ.hexagon_rearrangedN (c • tB ℂ 2 X1 X2) (c • tB ℂ 2 X2 X3)
    (c • tB ℂ 2 X1 X3) _ _ _
    (by rw [add_assoc]; exact ((Commute.refl _).add_right cA).symm)
    (by rw [add_comm (c • tB ℂ 2 X1 X2), add_assoc]; exact ((Commute.refl _).add_right cB).symm)
    (by rw [add_comm _ (c • tB ℂ 2 X1 X3)]; exact ((Commute.refl _).add_right cC).symm)
    (Ψ.hexagon_blocksN hc d12 d13 d23)

end Block

end QOU.KZ.Drinfeld
