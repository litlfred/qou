import QOU.Core.GluingDirections
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SignExp

/-!
# The signs of the logarithms of a surgery: `sign_eq`

Archimedean step: T1 TileLabels.sign_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.GluingSignParity QOU.Core.SignOf Equiv TilePt ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- The sign of the logarithm of an ideal edge. -/
noncomputable def TileLabels.sign (L : TileLabels G) (i : Fin n) (a b : Fin 4) : ZMod 2 := signOf (exp (L.c i (TilePt.v a) (TilePt.v b))) (labelP (L.x i) (TilePt.v a) (TilePt.v b))

theorem TileLabels.sign_eq (L : TileLabels G) (i : Fin n) (a b : Fin 4) : (logSign (labelP (L.x i)) (L.c i) (TilePt.v a) (TilePt.v b) : ZMod 2) = L.sign i a b := by
  unfold logSign TileLabels.sign signOf
  split_ifs <;> simp

end QOU.HyperbolicVolume.Neumann
