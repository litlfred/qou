import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.EquivariantΒinv

/-!
# `Braiding`, step 8 of 8: `βmat_natural`

Split from `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 βmat_natural
-/

noncomputable section
namespace QOU.KZ.Drinfeld
open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (c : ℂ)

/-- **Naturality of the braiding** (matrix form). -/
theorem βmat_natural {X₁ X₂ Y₁ Y₂ : Obj} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    βmat c Y₁ Y₂ * kron f.1 g.1 = kron g.1 f.1 * βmat c X₁ X₂ := by
  have hL : ∀ a, a.trace = 0 → kron f.1 g.1 * blk (bL X₁ X₂) a = blk (bL Y₁ Y₂) a * kron f.1 g.1 :=
    fun a ha => by
      rw [blk_bL, blk_bL, kron_mul, kron_mul, Matrix.mul_one, Matrix.one_mul, f.2 a ha]
  have hR : ∀ a, a.trace = 0 → kron f.1 g.1 * blk (bR X₁ X₂) a = blk (bR Y₁ Y₂) a * kron f.1 g.1 :=
    fun a ha => by
      rw [blk_bR, blk_bR, kron_mul, kron_mul, Matrix.mul_one, Matrix.one_mul, g.2 a ha]
  have ht := intertwine_tsl (kron f.1 g.1) hL hR
  have he : kron f.1 g.1 * expi (c • tsl (bL X₁ X₂) (bR X₁ X₂)) =
      expi (c • tsl (bL Y₁ Y₂) (bR Y₁ Y₂)) * kron f.1 g.1 :=
    KZIntertwine.exp_intertwine _ _ _ (by
      rw [Matrix.mul_smul, Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, ht])
  rw [βmat, βmat, Matrix.mul_assoc, ← he, ← Matrix.mul_assoc, reidx_swap_kron, Matrix.mul_assoc]

end QOU.KZ.Drinfeld
