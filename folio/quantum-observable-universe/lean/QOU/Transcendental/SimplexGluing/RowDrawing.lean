import QOU.Core.RowFlips
import QOU.Transcendental.SimplexGluing.ChainDrawing
import QOU.Transcendental.SimplexGluing.CrossingBoth
import QOU.Transcendental.SimplexGluing.FlipLayer
import QOU.Transcendental.SimplexGluing.MarkedHomeo

/-!
# SimplexGluing: a row of crossings is a product of shears

* `shearWord ℓ m`: the product of the shears of the crossings `1`, …, `m`.
* `exists_row_drawing`: let `M 2`, …, `M (3 (p - 1) + 1)` be the triangulations of a surface `Z` between the flips of a
  row of crossings. There are two homeomorphisms from `Z` to the pillowcase without its corners that differ by an
  isotopy. The first draws the first triangulation as after the second flip of a crossing, by straight triangles. The
  second draws the last triangulation as the image, under the product of the shears of the crossings `1`, …, `p - 1`,
  of the straight drawing after the first flip of a crossing.

Archimedean step: T3 `exists_row_drawing`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- The product of the shears of the first crossings. -/
def shearWord (ℓ : ℕ → Bool) : ℕ → ℝ × ℝ → ℝ × ℝ
  | 0 => id
  | m + 1 => fun x => shearWord ℓ m (crossShear (ℓ (m + 1)) x)

/-- **A row of crossings is a product of shears.** -/
theorem exists_row_drawing {Z : Type} [TopologicalSpace Z] {ℓ : ℕ → Bool}
    {M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Z} {q : ℕ → Point (Fin 4) ℝ 2 → Z} {p : ℕ} (hp : 2 ≤ p)
    (hM : IsMarked (M 2)) (rM : Respects ℝ (Glue.rowE ℓ 2) (M 2)) (pM : ∀ s, IsProperMap (M 2 s))
    (hq : ∀ k, 2 ≤ k → k ≤ 3 * (p - 1) → FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q k) (rowNu ℓ M k) (M (k + 1)) ∧
      ∀ x x', foot x = foot x' → q k x = q k x') :
    ∃ h h' : Z ≃ OpenPillow, Continuous h ∧ Continuous h.symm ∧ Continuous h' ∧ Continuous h'.symm ∧
      IsotopicMaps h h' ∧ (∀ s a, (h (M 2 s a)).1 = Pillowcase.mk (crossDraw₂ (ℓ 1) s a.coord)) ∧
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
  -- One crossing, on the pillowcase.
  obtain ⟨-, ν, pν, mν, rν, dν⟩ := exists_chain_drawing
  have std : ∀ b, ∃ (u₀ u₂ : Point (Fin 4) ℝ 2 → OpenPillow) (N₁ N₂ N₃ : Fin 4 → Point (Fin 3) ℝ 2 → OpenPillow)
      (W : OpenPillow ≃ OpenPillow), (FlipMaps (Glue.blockF b 0) (Glue.blockG b 0) u₀ ν N₁ ∧
        ∀ x x', foot x = foot x' → u₀ x = u₀ x') ∧
      (FlipMaps (Glue.blockF b 2) (Glue.blockG b 2) u₂
        (fun s (a : Point (Fin 3) ℝ 2) => N₂ s (a.map (Glue.blockρ b 1 s))) N₃ ∧
        ∀ x x', foot x = foot x' → u₂ x = u₂ x') ∧
      (IsMarked N₂ ∧ Respects ℝ (Glue.ofFun (Glue.block₂ b)) N₂ ∧ ∀ s, IsProperMap (N₂ s)) ∧
      (Glue.ofFun (Glue.block₂ b)).IsSurf ∧ Continuous W ∧ Continuous W.symm ∧
      (∀ s a, (N₁ s a).1 = Pillowcase.mk (crossDraw₁ b s a.coord)) ∧
      (∀ s a, (W (N₂ s a)).1 = Pillowcase.mk (crossDraw₂ b s a.coord)) ∧
      ∀ s (a : Point (Fin 3) ℝ 2), (W (N₃ s (a.map (Glue.blockρ b 2 s)))).1 =
        Pillowcase.mk (crossShear b (chainDraw s a.coord)) := by
    intro b
    obtain ⟨⟨n1, d1, e1⟩, ⟨n2, d2, e2⟩, ⟨n3, d3, -⟩, -⟩ := Glue.chain_block b
    obtain ⟨u₀, N₁, -, F₀, f₀, m₁, p₁⟩ := exists_flip_layer mν pν n1 fun a ha => rν _ _ _ _ d1 a ha
    have r₁ := F₀.up n1 rν
    rw [e1] at r₁
    have r₁' := (respects_relab (Glue.blockρ b 0)).2 r₁
    obtain ⟨u₁, N₂, -, F₁, f₁, m₂, p₂⟩ := exists_flip_layer (m₁.relab (Glue.blockρ b 0))
      (fun s => (p₁ s).comp (pmap _)) n2 fun a ha => r₁' _ _ _ _ d2 a ha
    have r₂ := F₁.up n2 r₁'
    rw [e2] at r₂
    have r₂' := (respects_relab (Glue.blockρ b 1)).2 r₂
    obtain ⟨u₂, N₃, -, F₂, f₂, -, -⟩ := exists_flip_layer (m₂.relab (Glue.blockρ b 1))
      (fun s => (p₂ s).comp (pmap _)) n3 fun a ha => r₂' _ _ _ _ d3 a ha
    obtain ⟨w₁, W, cW, cW', -, w₂, w₃⟩ := exists_row_crossing b F₀ F₁ F₂ f₀ f₁ f₂ (h := id) dν
    refine ⟨u₀, u₂, N₁, N₂, N₃, W, ⟨F₀, f₀⟩, ⟨F₂, f₂⟩, ⟨m₂, r₂, p₂⟩, ?_, cW, cW', w₁, w₂, w₃⟩
    rw [← e2]
    exact ((e1 ▸ Glue.chain_isSurf.flip n1 d1 : (Glue.ofFun (Glue.block₁ b)).IsSurf).relab _).flip n2 d2
  obtain ⟨-, u₂, -, N₂, N₃, W, -, ⟨F₂, f₂⟩, ⟨m₂, r₂, p₂⟩, hS, cW, cW', -, w₂, w₃⟩ := std (ℓ 1)
  -- The homeomorphism that takes the given second row to it.
  obtain ⟨j, cj, cj', hj⟩ := exists_marked_homeo (E := Glue.rowE ℓ 2) hS hM rM pM m₂ r₂ p₂
  obtain ⟨G₂, g₂⟩ := hq 2 le_rfl (by omega)
  have j₃ : ∀ s a, j (M 3 s a) = N₃ s a := fun s a => G₂.unique g₂ F₂ f₂ (k := j) (fun s a => hj s _) s a
  -- The rows, one crossing after the other.
  have shear : ∀ m, ∃ T : OpenPillow ≃ OpenPillow, Continuous T ∧ Continuous T.symm ∧
      ∀ z x, z.1 = Pillowcase.mk x ↔ (T z).1 = Pillowcase.mk (shearWord ℓ m x) := by
    have one : ∀ b, ∃ T : OpenPillow ≃ OpenPillow, Continuous T ∧ Continuous T.symm ∧
        ∀ z x, z.1 = Pillowcase.mk x ↔ (T z).1 = Pillowcase.mk (crossShear b x) := by
      have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
      have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
      intro b
      cases b with
      | false =>
        obtain ⟨T, a, b, c, d⟩ := exists_pillow_action
          ⟨fun x => (x.1, x.2 - x.1), fun x => (x.1, x.2 + x.1), fun x => Prod.ext rfl (sub_add_cancel _ _),
            fun x => Prod.ext rfl (add_sub_cancel_right _ _)⟩ (c1.prodMk (c2.sub c1)) (c1.prodMk (c2.add c1))
          (fun {x y} h => by
            have := h.linear 1 0 (-1) 1
            push_cast at this
            convert this using 2 <;> simp only [Equiv.coe_fn_mk] <;> ring)
          (fun {x y} h => by
            have := h.linear 1 0 1 1
            push_cast at this
            convert this using 2 <;> simp only [Equiv.coe_fn_symm_mk] <;> ring)
          (fun x => by
            rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
            constructor
            · rintro ⟨m, n, e⟩
              have e1 := congrArg Prod.fst e
              have e2 := congrArg Prod.snd e
              simp only [Equiv.coe_fn_mk] at e1 e2
              exact ⟨m, n + m, Prod.ext e1 (by push_cast; linarith)⟩
            · rintro ⟨m, n, rfl⟩
              exact ⟨m, n - m, Prod.ext rfl (by simp only [Equiv.coe_fn_mk]; push_cast; ring)⟩)
        exact ⟨T, a, b, fun z x => ⟨c z x, fun e => by
          have := d _ _ e
          rw [T.symm_apply_apply] at this
          exact this.trans (congrArg _ (Prod.ext rfl (sub_add_cancel _ _)))⟩⟩
      | true =>
        obtain ⟨T, a, b, c, d⟩ := exists_pillow_action
          ⟨fun x => (x.1 - x.2, x.2), fun x => (x.1 + x.2, x.2), fun x => Prod.ext (sub_add_cancel _ _) rfl,
            fun x => Prod.ext (add_sub_cancel_right _ _) rfl⟩ ((c1.sub c2).prodMk c2) ((c1.add c2).prodMk c2)
          (fun {x y} h => by
            have := h.linear 1 (-1) 0 1
            push_cast at this
            convert this using 2 <;> simp only [Equiv.coe_fn_mk] <;> ring)
          (fun {x y} h => by
            have := h.linear 1 1 0 1
            push_cast at this
            convert this using 2 <;> simp only [Equiv.coe_fn_symm_mk] <;> ring)
          (fun x => by
            rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
            constructor
            · rintro ⟨m, n, e⟩
              have e1 := congrArg Prod.fst e
              have e2 := congrArg Prod.snd e
              simp only [Equiv.coe_fn_mk] at e1 e2
              exact ⟨m + n, n, Prod.ext (by push_cast; linarith) e2⟩
            · rintro ⟨m, n, rfl⟩
              exact ⟨m - n, n, Prod.ext (by simp only [Equiv.coe_fn_mk]; push_cast; ring) rfl⟩)
        exact ⟨T, a, b, fun z x => ⟨c z x, fun e => by
          have := d _ _ e
          rw [T.symm_apply_apply] at this
          exact this.trans (congrArg _ (Prod.ext (sub_add_cancel _ _) rfl))⟩⟩
    intro m
    induction m with
    | zero => exact ⟨Equiv.refl _, continuous_id, continuous_id, fun z x => Iff.rfl⟩
    | succ m ih =>
      obtain ⟨T, cT, cT', hT⟩ := ih
      obtain ⟨U, cU, cU', hU⟩ := one (ℓ (m + 1))
      exact ⟨U.trans T, cT.comp cU, cU'.comp cT', fun z x => (hU _ _).trans (hT _ _)⟩
  have ρ0 : ∀ m, Glue.rowρ ℓ (3 * m) = Glue.blockρ (ℓ m) 2 := fun m => by
    unfold Glue.rowρ
    rw [if_pos (by omega), show 3 * m / 3 = m by omega]
  have F0 : ∀ m (r : Fin 3), Glue.rowF ℓ (3 * m + r) = Glue.blockF (ℓ (m + 1)) r ∧
      Glue.rowG ℓ (3 * m + r) = Glue.blockG (ℓ (m + 1)) r := fun m r => by
    have hr := r.isLt
    have hf : Fin.ofNat 3 (3 * m + r) = r := Fin.ext (by change (3 * m + r.val) % 3 = r.val; omega)
    unfold Glue.rowF Glue.rowG
    rw [hf, show (3 * m + r.val) / 3 = m by omega]
    exact ⟨rfl, rfl⟩
  have ρ1 : ∀ m, Glue.rowρ ℓ (3 * m + 1) = Glue.blockρ (ℓ (m + 1)) 0 := fun m => by
    unfold Glue.rowρ
    rw [if_neg (by omega), if_pos (by omega), show (3 * m + 1) / 3 = m by omega]
  have ρ2 : ∀ m, Glue.rowρ ℓ (3 * m + 2) = Glue.blockρ (ℓ (m + 1)) 1 := fun m => by
    unfold Glue.rowρ
    rw [if_neg (by omega), if_neg (by omega), show (3 * m + 2) / 3 = m by omega]
  have step : ∀ m, m + 2 ≤ p → FlipMaps (Glue.blockF (ℓ (m + 2)) 0) (Glue.blockG (ℓ (m + 2)) 0)
      (q (3 * (m + 1))) (rowNu ℓ M (3 * (m + 1))) (M (3 * (m + 1) + 1)) ∧
      ∀ x x', foot x = foot x' → q (3 * (m + 1)) x = q (3 * (m + 1)) x' := fun m hm => by
    obtain ⟨A₀, a₀⟩ := hq (3 * (m + 1)) (by omega) (by omega)
    refine ⟨?_, a₀⟩
    rw [← (F0 (m + 1) 0).1, ← (F0 (m + 1) 0).2]
    exact A₀
  have rows : ∀ m, m + 2 ≤ p → ∃ h' : Z ≃ OpenPillow, Continuous h' ∧ Continuous h'.symm ∧
      IsotopicMaps (j.trans W) h' ∧ ∀ s (a : Point (Fin 3) ℝ 2), (h' (rowNu ℓ M (3 * (m + 1)) s a)).1 =
        Pillowcase.mk (shearWord ℓ (m + 1) (chainDraw s a.coord)) := by
    intro m
    induction m with
    | zero =>
      intro _
      refine ⟨j.trans W, cW.comp cj, cj'.comp cW', ⟨fun _ => Equiv.refl _, continuous_snd, continuous_snd,
        fun _ => rfl, fun _ => rfl⟩, fun s a => ?_⟩
      change (W (j (M 3 s (a.map (Glue.rowρ ℓ (3 * 1) s))))).1 = _
      rw [j₃, ρ0]
      exact w₃ s a
    | succ m ih =>
      intro hm
      obtain ⟨h', c, c', i, hh⟩ := ih (by omega)
      obtain ⟨T, cT, cT', hT⟩ := shear (m + 1)
      obtain ⟨B₀, a₀⟩ := step m (by omega)
      obtain ⟨A₁, a₁⟩ := hq (3 * (m + 1) + 1) (by omega) (by omega)
      obtain ⟨A₂, a₂⟩ := hq (3 * (m + 1) + 2) (by omega) (by omega)
      have B₁ : FlipMaps (Glue.blockF (ℓ (m + 2)) 1) (Glue.blockG (ℓ (m + 2)) 1) (q (3 * (m + 1) + 1))
          (fun s (a : Point (Fin 3) ℝ 2) => M (3 * (m + 1) + 1) s (a.map (Glue.blockρ (ℓ (m + 2)) 0 s)))
          (M (3 * (m + 1) + 2)) := by
        rw [← (F0 (m + 1) 1).1, ← (F0 (m + 1) 1).2, ← ρ1 (m + 1)]
        exact A₁
      have B₂ : FlipMaps (Glue.blockF (ℓ (m + 2)) 2) (Glue.blockG (ℓ (m + 2)) 2) (q (3 * (m + 1) + 2))
          (fun s (a : Point (Fin 3) ℝ 2) => M (3 * (m + 1) + 2) s (a.map (Glue.blockρ (ℓ (m + 2)) 1 s)))
          (M (3 * (m + 1 + 1))) := by
        rw [← (F0 (m + 1) 2).1, ← (F0 (m + 1) 2).2, ← ρ2 (m + 1)]
        exact A₂
      obtain ⟨-, V, cV, cV', iV, -, v⟩ := exists_row_crossing (ℓ (m + 2)) B₀ B₁ B₂ a₀ a₁ a₂
        (h := fun z => T.symm (h' z)) fun s a => (hT _ _).2 (by rw [T.apply_symm_apply]; exact hh s a)
      refine ⟨h'.trans ((T.symm.trans V).trans T), cT.comp (cV.comp (cT'.comp c)), c'.comp (cT.comp (cV'.comp cT')),
        (isotopicMaps_rules (Y' := OpenPillow)).2.1 i ?_, fun s a => ?_⟩
      · obtain ⟨Φ, k, k', k0, k1⟩ := (isotopicMaps_rules (k := V)).2.2 T cT cT' iV
        refine ⟨Φ, k, k', k0, fun z => ?_⟩
        have := k1 (T.symm (h' z))
        change Φ 1 (T (T.symm (h' z))) = _ at this
        rwa [T.apply_symm_apply] at this
      · have e := (hT _ _).1 (v s a)
        rw [← ρ0 (m + 2)] at e
        exact e
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hp
  obtain ⟨h', c, c', i, hh⟩ := rows m le_rfl
  obtain ⟨T, cT, cT', hT⟩ := shear (m + 1)
  obtain ⟨B₀, a₀⟩ := step m le_rfl
  refine ⟨j.trans W, h', cW.comp cj, cj'.comp cW', c, c', i, fun s a => ?_, fun s a => ?_⟩
  · change (W (j (M 2 s a))).1 = _
    rw [hj]
    exact w₂ s a
  · -- The first flip of the last crossing.
    obtain ⟨u₀, -, N₁, -, -, -, ⟨E₀, b₀⟩, -, -, -, -, -, w₁, -, -⟩ := std (ℓ (m + 2))
    have e : ∀ s a, T.symm (h' (M (3 * (m + 1) + 1) s a)) = N₁ s a :=
      B₀.unique a₀ E₀ b₀ (k := fun z => T.symm (h' z)) fun s a => Subtype.ext
        (((hT _ _).2 (by rw [T.apply_symm_apply]; exact hh s a)).trans (dν s a).symm)
    have e' := (hT _ _).1 ((congrArg Subtype.val (e s a)).trans (w₁ s a))
    rw [T.apply_symm_apply] at e'
    exact e'

end QOU.Core.SimplexGluing
