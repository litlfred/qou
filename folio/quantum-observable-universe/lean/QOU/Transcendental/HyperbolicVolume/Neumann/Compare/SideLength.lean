import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileValue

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

/-- The logarithm of the length of a side. -/
noncomputable def TileLabels.logLength (L : TileLabels G) (d : Side n) : ℂ :=
  L.c d.1 (.v (rotFace d.2.1 d.2.2)) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))) - L.c d.1 (.v d.2.1) (.v (rotFace d.2.1 d.2.2)) -
    L.c d.1 (.v d.2.1) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2)))

/-- The length of a side, as a complex number. -/
noncomputable def TileLabels.length (L : TileLabels G) (d : Side n) : ℂ :=
  labelP (L.x d.1) (.v (rotFace d.2.1 d.2.2)) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))) / (labelP (L.x d.1) (.v d.2.1) (.v (rotFace d.2.1 d.2.2)) *
    labelP (L.x d.1) (.v d.2.1) (.v (rotFace d.2.1 (rotFace d.2.1 d.2.2))))

theorem TileLabels.edgeLog_eq (L : TileLabels G) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    L.edgeLog (sideKey d) = L.logLength (rot (rot d)) - L.logLength (rot d) := by
  obtain ⟨i, a, k⟩ := d
  have h01 := L.symm i (.v 0) (.v 1)
  have h02 := L.symm i (.v 0) (.v 2)
  have h03 := L.symm i (.v 0) (.v 3)
  have h12 := L.symm i (.v 1) (.v 2)
  have h13 := L.symm i (.v 1) (.v 3)
  have h23 := L.symm i (.v 2) (.v 3)
  fin_cases a <;> fin_cases k <;> first | exact absurd rfl hd | skip
  all_goals
    simp [TileLabels.edgeLog, TileLabels.logLength, sideKey, rot, rotFace, edgeLabel, h01, h02, h03, h12, h13, h23]
    ring

theorem rotFace_facts : ∀ v k : Fin 4, v ≠ k → rotFace v k ≠ v ∧ rotFace v k ≠ k ∧ rotFace v (rotFace v k) ≠ v ∧ rotFace v (rotFace v k) ≠ k ∧
    rotFace v k ≠ rotFace v (rotFace v k) := by decide

theorem TileLabels.length_ne (L : TileLabels G) {d : Side n} (hd : d.2.1 ≠ d.2.2) : L.length d ≠ 0 := by
  obtain ⟨h1, -, h3, -, h5⟩ := rotFace_facts _ _ hd
  have hp : ∀ a b : Fin 4, a ≠ b → labelP (L.x d.1) (.v a) (.v b) ≠ 0 := fun a b hab => (L.log d.1 (.v a) (.v b) hab).1
  exact div_ne_zero (hp _ _ h5) (mul_ne_zero (hp _ _ h1.symm) (hp _ _ h3.symm))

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
