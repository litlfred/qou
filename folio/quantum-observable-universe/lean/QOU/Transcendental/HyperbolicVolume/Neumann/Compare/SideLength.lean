import QOU.Core.RotFaceFacts
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength.LogLengthCross

/-!
# The sides of the vertex links

The vertex links of a triangulation with labels are triangles. A side has a length, as a complex number and as a logarithm, and the ratios of the sides are
the shape parameters. Across a side the lengths change by the factor of the vertex.

Archimedean step: T1 LabelData.length_facts
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The lengths across a side.** -/
theorem LabelData.length_cross (E : LabelData h Γ z) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    E.L.length (cross G d) * E.w (E.γ d.1 d.2.2) (E.v d.1 d.2.1) ^ 2 = -E.L.length d := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := rotFace_facts _ _ hd
  have hr : ∀ a k : Fin 4, a ≠ k → rotFace a (rotFace a (rotFace a (rotFace a k))) = rotFace a k := by decide
  have hn : ∀ a k : Fin 4, a ≠ k → a ≠ rotFace a (rotFace a k) := by decide
  have hc : ∀ a b : Fin 4, a ≠ d.2.2 → b ≠ d.2.2 → a ≠ b →
      labelP (E.L.x (G.partner d.1 d.2.2).1) (.v (G.perm d.1 d.2.2 a)) (.v (G.perm d.1 d.2.2 b)) =
      E.w (E.γ d.1 d.2.2) (E.v d.1 a) * E.w (E.γ d.1 d.2.2) (E.v d.1 b) * labelP (E.L.x d.1) (.v a) (.v b) := fun a b h1 h2 h3 => by
    have := E.L.det d.1 d.2.2 (.v a) (.v b) h1 h2 h3
    simpa only [TilePt.map, TilePt.ext, E.L_w] using this
  have hs : ∀ a b : Fin 4, labelP (E.L.x d.1) (.v b) (.v a) = -labelP (E.L.x d.1) (.v a) (.v b) := fun a b => by unfold labelP; ring
  have hp : ∀ a b : Fin 4, a ≠ b → labelP (E.L.x d.1) (.v a) (.v b) ≠ 0 := fun a b hab => (E.L.log d.1 (.v a) (.v b) hab).1
  unfold TileLabels.length cross
  dsimp only
  rw [rotFace_perm h _ _ _ _ hd, rotFace_perm h _ _ _ _ (hn _ _ hd), hr _ _ hd, hc _ _ h4 h2 h5.symm, hc _ _ hd h2 h1.symm, hc _ _ hd h4 h3.symm,
    hs (rotFace d.2.1 d.2.2) (rotFace d.2.1 (rotFace d.2.1 d.2.2))]
  have q1 := hp _ _ h1.symm
  have q3 := hp _ _ h3.symm
  have w1 := (E.exp_m (E.γ d.1 d.2.2) (E.v d.1 d.2.1)).1
  have w2 := (E.exp_m (E.γ d.1 d.2.2) (E.v d.1 (rotFace d.2.1 d.2.2))).1
  have w3 := (E.exp_m (E.γ d.1 d.2.2) (E.v d.1 (rotFace d.2.1 (rotFace d.2.1 d.2.2)))).1
  rw [div_mul_eq_mul_div, ← neg_div, div_eq_div_iff (by simp only [mul_ne_zero_iff]; tauto) (mul_ne_zero q1 q3)]
  ring

end QOU.HyperbolicVolume.Neumann
