import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.ExpiTsl

/-!
# `Hexagon`, step 5 of 14: `hexagon_sl`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hexagon_sl
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Block

variable {L : Type} [Fintype L] [DecidableEq L] (Ψ : Associator.{0}) {c : ℂ}
  (hc : Transcendental ℚ c)

/-- **The block hexagon** with the `sl₂` braiding residues. -/
theorem hexagon_sl {X1 X2 X3 : Finset L} (d12 : Disjoint X1 X2) (d13 : Disjoint X1 X3)
    (d23 : Disjoint X2 X3) :
    Φt Ψ hc X2 X3 X1 X3 * expi (c • tsl X1 (X2 ∪ X3)) * Φt Ψ hc X1 X2 X2 X3 =
      expi (c • tsl X1 X3) * Φt Ψ hc X1 X2 X1 X3 * expi (c • tsl X1 X2) := by
  have d : Disjoint X1 (X2 ∪ X3) := Finset.disjoint_union_right.2 ⟨d12, d13⟩
  set z₂ := expi ((-(c * ((1 / 2 : ℂ) * (X1.card * X2.card : ℕ)))) • (1 : EndL L))
  set z₃ := expi ((-(c * ((1 / 2 : ℂ) * (X1.card * X3.card : ℕ)))) • (1 : EndL L))
  have hz : expi ((-(c * ((1 / 2 : ℂ) * (X1.card * (X2 ∪ X3).card : ℕ)))) • (1 : EndL L)) =
      z₂ * z₃ := by
    rw [expi_scalar_mul, Finset.card_union_of_disjoint d23]
    congr 2; push_cast; ring
  rw [expi_tsl d, expi_tsl d13, expi_tsl d12, tB_union_right d23, smul_add, hz]
  have H := hexagon_gl Ψ hc d12 d13 d23
  have c2 : ∀ M, Commute z₂ M := commute_expi_scalar _
  have c3 : ∀ M, Commute z₃ M := commute_expi_scalar _
  calc Φt Ψ hc X2 X3 X1 X3 * (expi (c • tB ℂ 2 X1 X2 + c • tB ℂ 2 X1 X3) * (z₂ * z₃)) *
        Φt Ψ hc X1 X2 X2 X3
      = Φt Ψ hc X2 X3 X1 X3 * expi (c • tB ℂ 2 X1 X2 + c • tB ℂ 2 X1 X3) * Φt Ψ hc X1 X2 X2 X3 *
          (z₂ * z₃) := by
        simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc z₂ z₃, ← ((c2 _).mul_left (c3 _)).eq]
    _ = expi (c • tB ℂ 2 X1 X3) * Φt Ψ hc X1 X2 X1 X3 * expi (c • tB ℂ 2 X1 X2) * (z₂ * z₃) := by
        rw [H]
    _ = expi (c • tB ℂ 2 X1 X3) * z₃ * Φt Ψ hc X1 X2 X1 X3 * (expi (c • tB ℂ 2 X1 X2) * z₂) := by
        simp only [Matrix.mul_assoc]
        rw [(c2 z₃).eq, ← Matrix.mul_assoc (expi (c • tB ℂ 2 X1 X2)) z₃ z₂,
          ← (c3 (expi (c • tB ℂ 2 X1 X2))).eq, Matrix.mul_assoc z₃,
          ← Matrix.mul_assoc (Φt Ψ hc X1 X2 X1 X3) z₃, ← (c3 (Φt Ψ hc X1 X2 X1 X3)).eq,
          Matrix.mul_assoc z₃]

end Block

end QOU.KZ.Drinfeld
