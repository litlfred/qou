import QOU.Core.RotFaceFacts
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SideLength.LengthNe

/-!
# The sides of the vertex links: `exp_mul_length`

Archimedean step: T1 LabelData.exp_mul_length
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags Equiv ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The ratio of two sides is the shape parameter** of the corner between them. -/
theorem LabelData.exp_mul_length (E : LabelData h Γ z) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    exp (logParam z (sideKey d)) * E.L.length (rot d) = -E.L.length (rot (rot d)) := by
  have hr : ∀ a k : Fin 4, a ≠ k → rotFace a (rotFace a (rotFace a k)) = k := by decide
  have hσ : ∀ a k : Fin 4, a ≠ k → ∃ σ : Perm (Fin 4), Perm.sign σ = 1 ∧ σ 0 = rotFace a (rotFace a k) ∧ σ 1 = rotFace a k ∧ σ 2 = a ∧ σ 3 = k := by decide
  obtain ⟨i, a, k⟩ := d
  obtain ⟨h1, h2, h3, h4, h5⟩ := rotFace_facts _ _ hd
  have hp : ∀ a b : Fin 4, a ≠ b → labelP (E.L.x i) (.v a) (.v b) ≠ 0 := fun a b hab => (E.L.log i (.v a) (.v b) hab).1
  have hs : ∀ a b : Fin 4, labelP (E.L.x i) (.v b) (.v a) = -labelP (E.L.x i) (.v a) (.v b) := fun a b => by unfold labelP; ring
  obtain ⟨σ, s0, e0, e1, e2, e3⟩ := hσ a k hd
  have key := E.shape i σ s0
  rw [show edgeKey (edgeFlag (i, σ)) = sideKey (i, a, k) by show (i, edgeLabel (σ 2) (σ 3)) = _; rw [e2, e3]; rfl, e0, e1, e2, e3] at key
  simp only [TileLabels.length, rot, hr a k hd] at h1 h2 h3 h4 h5 ⊢
  have q1 := hp _ _ h1.symm
  have q2 := hp _ _ h2
  have q3 := hp _ _ h3.symm
  have q4 := hp _ _ h4
  have q5 := hp _ _ hd
  rw [hs a (rotFace a k), hs a (rotFace a (rotFace a k))] at key
  rw [hs (rotFace a k) k]
  rw [mul_div_assoc', ← neg_div, div_eq_div_iff (mul_ne_zero q3 q5) (mul_ne_zero q5 q1)]
  linear_combination -labelP (E.L.x i) (.v a) (.v k) * key

end QOU.HyperbolicVolume.Neumann
