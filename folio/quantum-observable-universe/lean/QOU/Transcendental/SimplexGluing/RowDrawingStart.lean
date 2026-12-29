import QOU.Transcendental.SimplexGluing.RowDrawing

/-!
# SimplexGluing: the drawing of a row that starts with the second flip of a crossing

* `exists_row_drawing_start`: as `exists_row_drawing`, for a row of crossings that starts with the second flip of its
  first crossing. The first surface is drawn by `crossDraw₁`.

Archimedean step: T3 `exists_row_drawing_start`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- **A row that starts with the second flip of a crossing is a product of shears.** -/
theorem exists_row_drawing_start {Z : Type} [TopologicalSpace Z] {ℓ : ℕ → Bool}
    {M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Z} {q : ℕ → Point (Fin 4) ℝ 2 → Z} {p : ℕ} (hp : 2 ≤ p)
    (hM : IsMarked (M 1)) (rM : Respects ℝ (Glue.rowE ℓ 1) (M 1)) (pM : ∀ s, IsProperMap (M 1 s))
    (hq : ∀ k, 1 ≤ k → k ≤ 3 * (p - 1) → FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q k) (rowNu ℓ M k) (M (k + 1)) ∧
      ∀ x x', foot x = foot x' → q k x = q k x') :
    ∃ h h' : Z ≃ OpenPillow, Continuous h ∧ Continuous h.symm ∧ Continuous h' ∧ Continuous h'.symm ∧
      IsotopicMaps h h' ∧ (∀ s a, (h (M 1 s a)).1 = Pillowcase.mk (crossDraw₁ (ℓ 1) s a.coord)) ∧
      ∀ s a, (h' (M (3 * (p - 1) + 1) s a)).1 =
        Pillowcase.mk (shearWord ℓ (p - 1) (crossDraw₁ (ℓ p) s a.coord)) := by
  have ind3 : Topology.IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
  have hmap : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
    ind3.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind3.continuous)
  have pmap : ∀ σ : Equiv.Perm (Fin 3), IsProperMap fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ => by
    let e : Point (Fin 3) ℝ 2 ≃ₜ Point (Fin 3) ℝ 2 := ⟨⟨fun p => p.map σ, fun p => p.map σ⁻¹,
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.symm_apply_apply i)),
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.apply_symm_apply i))⟩, hmap _, hmap _⟩
    exact e.isProperMap
  obtain ⟨⟨n1, d1, e1⟩, ⟨n2, d2, e2⟩, ⟨n3, d3, -⟩, -⟩ := Glue.chain_block (ℓ 1)
  have hS : (Glue.rowE ℓ 1).IsSurf := by
    change (Glue.ofFun (Glue.block₁ (ℓ 1))).IsSurf
    rw [← e1]; exact Glue.chain_isSurf.flip n1 d1
  -- The first crossing, on the pillowcase.
  obtain ⟨-, ν, pν, mν, rν, dν⟩ := exists_chain_drawing
  obtain ⟨u₀, N₁, -, F₀, f₀, m₁, p₁⟩ := exists_flip_layer mν pν n1 fun a ha => rν _ _ _ _ d1 a ha
  have r₁ := F₀.up n1 rν
  rw [e1] at r₁
  have r₁' := (respects_relab (Glue.blockρ (ℓ 1) 0)).2 r₁
  obtain ⟨u₁, N₂, -, F₁, f₁, m₂, p₂⟩ := exists_flip_layer (m₁.relab (Glue.blockρ (ℓ 1) 0))
    (fun s => (p₁ s).comp (pmap _)) n2 fun a ha => r₁' _ _ _ _ d2 a ha
  have r₂ := F₁.up n2 r₁'
  rw [e2] at r₂
  have r₂' := (respects_relab (Glue.blockρ (ℓ 1) 1)).2 r₂
  obtain ⟨u₂, N₃, -, F₂, f₂, -, -⟩ := exists_flip_layer (m₂.relab (Glue.blockρ (ℓ 1) 1))
    (fun s => (p₂ s).comp (pmap _)) n3 fun a ha => r₂' _ _ _ _ d3 a ha
  obtain ⟨w₁, W, cW, cW', iW, w₂, -⟩ := exists_row_crossing (ℓ 1) F₀ F₁ F₂ f₀ f₁ f₂ (h := id) dν
  -- The homeomorphism that takes the given first row to it.
  obtain ⟨j, cj, cj', hj⟩ := exists_marked_homeo (E := Glue.rowE ℓ 1) hS hM rM pM m₁ r₁ p₁
  obtain ⟨G₁, g₁⟩ := hq 1 le_rfl (by omega)
  have j₂ : ∀ s a, j (M 2 s a) = N₂ s a := fun s a => G₁.unique g₁ F₁ f₁ (k := j) (fun s a => hj s _) s a
  -- The second row is a triangulation too.
  have M2 : M 2 = fun s a => j.symm (N₂ s a) := funext fun s => funext fun a => by
    rw [← j₂, j.symm_apply_apply]
  let J : OpenPillow ≃ₜ Z := ⟨j.symm, cj', cj⟩
  have hM2 : IsMarked (M 2) := by
    rw [M2]
    exact ⟨fun h e => m₂.one h (j.symm.injective e), fun u v w e e' =>
      m₂.two u v w (j.symm.injective e) (j.symm.injective e'), fun z => by
        obtain ⟨s, a, e⟩ := m₂.surj (j z)
        exact ⟨s, a, by rw [e, j.symm_apply_apply]⟩⟩
  have rM2 : Respects ℝ (Glue.rowE ℓ 2) (M 2) := by
    rw [M2]; exact fun s k s' σ e a ha => congrArg j.symm (r₂ s k s' σ e a ha)
  have pM2 : ∀ s, IsProperMap (M 2 s) := fun s => by
    rw [M2]; exact J.isProperMap.comp (p₂ s)
  obtain ⟨h, h', ch, ch', c1, c1', i, d, d'⟩ := exists_row_drawing hp hM2 rM2 pM2 fun k a b => hq k (by omega) b
  have hW : ∀ z, W (j z) = h z := by
    intro z
    obtain ⟨s, a, e⟩ := hM2.surj z
    rw [← e, j₂]
    exact Subtype.ext ((w₂ s a).trans (d s a).symm)
  refine ⟨j, h', cj, cj', c1, c1', ?_, fun s a => by rw [hj]; exact w₁ s a, d'⟩
  refine isotopicMaps_rules (Y' := OpenPillow) (k := h') |>.2.1 ?_ i
  obtain ⟨Φ, a1, a2, a3, a4⟩ := iW
  exact ⟨Φ, a1, a2, a3, fun z => (a4 (j z)).trans (hW z)⟩

end QOU.Core.SimplexGluing
