import QOU.Core.RotFaceFacts
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength.EdgeLogEq

/-!
# The sides of the vertex links: `length_ne`

Archimedean step: T1 TileLabels.length_ne
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

theorem TileLabels.length_ne (L : TileLabels G) {d : Side n} (hd : d.2.1 ≠ d.2.2) : L.length d ≠ 0 := by
  obtain ⟨h1, -, h3, -, h5⟩ := rotFace_facts _ _ hd
  have hp : ∀ a b : Fin 4, a ≠ b → labelP (L.x d.1) (.v a) (.v b) ≠ 0 := fun a b hab => (L.log d.1 (.v a) (.v b) hab).1
  exact div_ne_zero (hp _ _ h5) (mul_ne_zero (hp _ _ h1.symm) (hp _ _ h3.symm))

end QOU.HyperbolicVolume.Neumann
