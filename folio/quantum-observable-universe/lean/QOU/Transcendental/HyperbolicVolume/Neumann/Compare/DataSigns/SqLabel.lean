import QOU.Core.GluingDirections
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SignExp
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns.SignEq

/-!
# The signs of the logarithms of a surgery: `sq_label`

Archimedean step: T1 TileLabels.sq_label
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.GluingSignParity QOU.Core.SignOf Equiv TilePt ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

theorem TileLabels.sq_label (L : TileLabels G) (i : Fin n) {a b : Fin 4} (hab : a ≠ b) :
    labelP (L.x i) (TilePt.v a) (TilePt.v b) ≠ 0 ∧ exp (L.c i (TilePt.v a) (TilePt.v b)) ^ 2 = labelP (L.x i) (TilePt.v a) (TilePt.v b) ^ 2 := by
  obtain ⟨h1, h2⟩ := L.log i (TilePt.v a) (TilePt.v b) hab
  exact ⟨h1, by rw [← h2, pow_two, ← exp_add]; congr 1; ring⟩

end QOU.HyperbolicVolume.Neumann
