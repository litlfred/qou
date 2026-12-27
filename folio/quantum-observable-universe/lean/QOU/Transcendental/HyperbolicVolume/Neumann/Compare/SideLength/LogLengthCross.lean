import QOU.Core.RotFaceFacts
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength.ExpMulLength

/-!
# The sides of the vertex links: `logLength_cross`

Archimedean step: T1 LabelData.logLength_cross
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The logarithms of the lengths across a side.** -/
theorem LabelData.logLength_cross (E : LabelData h Γ z) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    E.L.logLength (cross G d) = E.L.logLength d - 2 * E.m (E.γ d.1 d.2.2) (E.v d.1 d.2.1) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := rotFace_facts _ _ hd
  have hr : ∀ a k : Fin 4, a ≠ k → rotFace a (rotFace a (rotFace a (rotFace a k))) = rotFace a k := by decide
  have hn : ∀ a k : Fin 4, a ≠ k → a ≠ rotFace a (rotFace a k) := by decide
  have hc : ∀ a b : Fin 4, a ≠ d.2.2 → b ≠ d.2.2 → a ≠ b → E.L.c (G.partner d.1 d.2.2).1 (.v (G.perm d.1 d.2.2 a)) (.v (G.perm d.1 d.2.2 b)) =
      E.L.c d.1 (.v a) (.v b) + E.m (E.γ d.1 d.2.2) (E.v d.1 a) + E.m (E.γ d.1 d.2.2) (E.v d.1 b) := fun a b h1 h2 h3 => by
    have := E.L.cross d.1 d.2.2 (.v a) (.v b) h1 h2 h3
    simpa only [TilePt.map, TilePt.ext, E.L_m] using this
  unfold TileLabels.logLength cross
  dsimp only
  rw [rotFace_perm h _ _ _ _ hd, rotFace_perm h _ _ _ _ (hn _ _ hd), hr _ _ hd, hc _ _ h4 h2 h5.symm, hc _ _ hd h2 h1.symm, hc _ _ hd h4 h3.symm,
    E.L.symm d.1 (.v (rotFace d.2.1 d.2.2)) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2)))]
  ring

end QOU.HyperbolicVolume.Neumann
