import QOU.Transcendental.SimplexGluing.Folded
import QOU.Transcendental.SimplexGluing.FoldedBridge
import QOU.Transcendental.SimplexGluing.FoldedIsotopy
import QOU.Transcendental.SimplexGluing.RowDrawingStart
import QOU.Transcendental.SimplexGluing.RowThickStart
import QOU.Transcendental.SimplexGluing.StartMap
import QOU.Transcendental.SimplexGluing.WordMap

/-!
# SimplexGluing: a stack of tetrahedra that starts with the second flip of a crossing

* `exists_stack_bridge`: let `G` be a gluing of tetrahedra that are the flips `1`, …, `3 (P - 1)` of a row of crossings
  with the letters `ℓ 1`, …, `ℓ P`, which are not all equal. At the start the surface is folded by `foldφ₂`, `foldτ₂`, at
  the end by `foldφ₁`, `foldτ₁`, and nothing else is glued. Then the glued space without the vertices is the product of
  the pillowcase with `[0, 1]`, with the curves of the slope `startSlope (ℓ 1)` collapsed at one end and those of the
  slope `wordSlope ℓ (P - 1) (lastSlope (ℓ P))` at the other, without its link.

Archimedean step: T3 `exists_stack_bridge`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- **A stack of tetrahedra fills the complement of four closed-up strands.** -/
theorem exists_stack_bridge {T : Type} {G : Glue T (Fin 4)} {ℓ : ℕ → Bool} {P : ℕ} (hP : 2 ≤ P)
    (hmix : ∃ t, 1 < t ∧ t ≤ P ∧ ℓ t ≠ ℓ 1) {n : ℕ → T} {α : ℕ → Equiv.Perm (Fin 4)}
    (hn : ∀ i < 3 * (P - 1), ∀ j < 3 * (P - 1), n i = n j → i = j) (hsurj : ∀ t, ∃ i < 3 * (P - 1), n i = t)
    {W : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2}
    (hW : ∀ i < 3 * (P - 1), FlipMaps (Glue.rowF ℓ (i + 1)) (Glue.rowG ℓ (i + 1))
      (fun p => Glue.pt G (n i) (p.map (α i))) (fun s a => W i s (a.map (Glue.rowρ ℓ (i + 1) s))) (W (i + 1)))
    (hWN : Respects ℝ (Glue.rowE ℓ (3 * (P - 1) + 1)) (W (3 * (P - 1))))
    (h₀ : ∀ s a, W 0 s a = W 0 (foldφ₂ (ℓ 1) s) (a.map (foldτ₂ (ℓ 1) s)))
    (h₁ : ∀ s a, W (3 * (P - 1)) s a = W (3 * (P - 1)) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s)))
    (hG : ∀ (Y : Type) (u' : ℕ → Point (Fin 4) ℝ 2 → Y) (W' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Y),
      (∀ i < 3 * (P - 1), FlipMaps (Glue.rowF ℓ (i + 1)) (Glue.rowG ℓ (i + 1)) (u' i)
        (fun s a => W' i s (a.map (Glue.rowρ ℓ (i + 1) s))) (W' (i + 1))) →
      (∀ s a, W' 0 s a = W' 0 (foldφ₂ (ℓ 1) s) (a.map (foldτ₂ (ℓ 1) s))) →
      (∀ s a, W' (3 * (P - 1)) s a = W' (3 * (P - 1)) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s))) →
      ∀ i < 3 * (P - 1), ∀ j < 3 * (P - 1), ∀ k σ, G (n i) k (n j) σ → ∀ p : Point (Fin 4) ℝ 2, p.coord k = 0 →
        u' i (p.map (α i)⁻¹) = u' j ((p.map σ).map (α j)⁻¹)) :
    ∃ e : Glue.Space G ℝ 2 ≃ {y : Bridge ℝ (startSlope (ℓ 1)).1 (startSlope (ℓ 1)).2
        (wordSlope ℓ (P - 1) (lastSlope (ℓ P))).1 (wordSlope ℓ (P - 1) (lastSlope (ℓ P))).2 // ¬y.IsLink},
      Continuous e ∧ Continuous e.symm := by
  have hS : (Glue.rowE ℓ 1).IsSurf := by
    obtain ⟨⟨n1, d1, e1⟩, -⟩ := Glue.chain_block (ℓ 1)
    change (Glue.ofFun (Glue.block₁ (ℓ 1))).IsSurf
    rw [← e1]; exact Glue.chain_isSurf.flip n1 d1
  -- Every triangle is flipped away.
  have hused : ∀ s, ∃ i < 3 * (P - 1), s = Glue.rowF ℓ (i + 1) ∨ s = Glue.rowG ℓ (i + 1) := by
    intro s
    have key : ∀ (b b' : Bool) (s : Fin 4), b' ≠ b → ((s = Glue.blockF b 1 ∨ s = Glue.blockG b 1) ∨
      s = Glue.blockF b 2 ∨ s = Glue.blockG b 2) ∨ s = Glue.blockF b' 0 ∨ s = Glue.blockG b' 0 := by decide
    obtain ⟨t, t1, t2, t3⟩ := hmix
    have hd := fun k r => row_data (R := ℝ) (ℓ := ℓ) (u := fun _ _ _ => ()) k r
    rcases key (ℓ 1) (ℓ t) s t3 with (hs | hs) | hs
    · have := hd 0 1
      exact ⟨0, by omega, by rw [show 0 + 1 = 3 * 0 + (1 : Fin 3).val from rfl, this.1, this.2.1]; exact hs⟩
    · have := hd 0 2
      exact ⟨1, by omega, by rw [show 1 + 1 = 3 * 0 + (2 : Fin 3).val from rfl, this.1, this.2.1]; exact hs⟩
    · have := hd (t - 1) 0
      refine ⟨3 * (t - 1) - 1, by omega, ?_⟩
      rw [show 3 * (t - 1) - 1 + 1 = 3 * (t - 1) + (0 : Fin 3).val by change _ = 3 * (t - 1) + 0; omega,
        this.1, this.2.1, show t - 1 + 1 = t by omega]
      exact hs
  obtain ⟨H, μ, e₀, cH, H0, hμ, rμ, pμ, ce, ce', -, -, M, q, M0, MN, hM, hQ⟩ := exists_folded (G := G) (3 * (P - 1))
    (E := fun i => Glue.rowE ℓ (i + 1)) hS (ρ := fun i => Glue.rowρ ℓ (i + 1)) (f := fun i => Glue.rowF ℓ (i + 1))
    (g := fun i => Glue.rowG ℓ (i + 1)) (fun i _ => (Glue.row_flip ℓ (i + 1)).1)
    (fun i _ => (Glue.row_flip ℓ (i + 1)).2.1) (fun i _ => (Glue.row_flip ℓ (i + 1)).2.2) hused hn hsurj hW hWN h₀ h₁ hG
  subst MN
  -- The first surface.
  have r1 : Respects ℝ (Glue.rowE ℓ 1) (M 0) := by
    rw [M0]; exact fun s k s' σ e a ha => Quot.sound (Relation.EqvGen.rel _ _ (.mk e ha))
  have m1 : IsMarked (M 0) := by
    rw [M0]
    exact hS.isMarked (fun s a s' a' => Glue.isOpen_nbhdSet.1 s s' a a') (by rintro ⟨s, a⟩; exact ⟨s, a, rfl⟩)
  have p1 : ∀ s, IsProperMap (M 0 s) := fun s => by
    rw [M0]
    obtain ⟨h1, h2, h3⟩ := Glue.isClosedMap_pt (c := 2) (Glue.rowE ℓ 1) s
    exact isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨h1, h2, fun y => (h3 y).isCompact⟩
  -- The flips, numbered from `1`.
  have sh : ∀ k, 1 ≤ k → k ≤ 3 * (P - 1) → ∃ i < 3 * (P - 1), k = i + 1 := fun k a b => ⟨k - 1, by omega, by omega⟩
  let M' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space (Glue.rowE ℓ 1) ℝ 2 := fun k => M (k - 1)
  have hF : ∀ k, 1 ≤ k → k ≤ 3 * (P - 1) →
      FlipMaps (Glue.rowF ℓ k) (Glue.rowG ℓ k) (q (k - 1)) (rowNu ℓ M' k) (M' (k + 1)) := by
    intro k a b
    obtain ⟨i, hi, rfl⟩ := sh k a b
    exact hM i hi
  have hq : ∀ k, 1 ≤ k → k ≤ 3 * (P - 1) → ∀ x, thick x ≤ H (q (k - 1) x) ∧ ∀ x', foot x = foot x' →
      q (k - 1) x = q (k - 1) x' := by
    intro k a b
    obtain ⟨i, hi, rfl⟩ := sh k a b
    exact hQ i hi
  obtain ⟨e₁, c1, c1'⟩ := exists_row_thick_start (ℓ := ℓ) (M := M') (q := fun k => q (k - 1)) hP hmix cH H0 hF
    (fun k a b x => (hq k a b x).1) m1 r1 p1 hμ rμ pμ
  obtain ⟨g, g', cg, cg', cg₁, cg₁', iso, dg, dg'⟩ := exists_row_drawing_start (ℓ := ℓ) (M := M') (q := fun k => q (k - 1))
    hP m1 r1 p1 fun k a b => ⟨hF k a b, fun x => (hq k a b x).2⟩
  -- The two descriptions of the foldings.
  have rel : ∀ x y : Under H,
      ((∃ s a, x.1 = (Glue.pt (Glue.rowE ℓ 1) s a, 0) ∧
          y.1 = (Glue.pt (Glue.rowE ℓ 1) (foldφ₂ (ℓ 1) s) (a.map (foldτ₂ (ℓ 1) s)), 0)) ∨
        ∃ s a, x.1 = (M (3 * (P - 1)) s a, H (M (3 * (P - 1)) s a)) ∧
          y.1 = (M (3 * (P - 1)) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s)),
            H (M (3 * (P - 1)) (foldφ₁ (ℓ P) s) (a.map (foldτ₁ (ℓ P) s))))) ↔
      FoldRel H (foldOf (M' 1) (foldφ₂ (ℓ 1)) fun s a => a.map (foldτ₂ (ℓ 1) s))
        (foldOf (M' (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s)) x y := by
    change ∀ x y : Under H, _ ↔ FoldRel H (foldOf (M 0) _ _) (foldOf (M (3 * (P - 1))) _ _) x y
    rw [M0]
    rintro ⟨⟨z, s⟩, hx⟩ ⟨⟨z', s'⟩, hy⟩
    constructor
    · rintro (⟨t, a, h1, h2⟩ | ⟨t, a, h1, h2⟩)
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
        exact .inl ⟨⟨t, a, rfl, rfl⟩, rfl, rfl⟩
      · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
        exact .inr ⟨⟨t, a, rfl, rfl⟩, rfl, rfl⟩
    · rintro (⟨⟨t, a, h1, h2⟩, h3, h4⟩ | ⟨⟨t, a, h1, h2⟩, h3, h4⟩)
      · exact .inl ⟨t, a, Prod.ext h1 h3, Prod.ext h2 h4⟩
      · dsimp only at h1 h2 h3 h4
        exact .inr ⟨t, a, Prod.ext h1 (h3.trans (congrArg H h1)), Prod.ext h2 (h4.trans (congrArg H h2))⟩
  let e₂ : Glue.Space G ℝ 2 ≃ _ := (e₀.trans ⟨Quot.map id fun x y => (rel x y).1, Quot.map id fun x y => (rel x y).2,
    by rintro ⟨x⟩; rfl, by rintro ⟨x⟩; rfl⟩).trans e₁
  have ce₂ : Continuous e₂ := c1.comp ((continuous_quot_lift _ continuous_quot_mk).comp ce)
  have ce₂' : Continuous e₂.symm := ce'.comp ((continuous_quot_lift _ continuous_quot_mk).comp c1')
  -- The two ends, drawn with straight lines.
  obtain ⟨T₀, ⟨cT₀, cT₀'⟩, hT₀, ⟨σ₀, π₀, hσ₀, hπ₀, d₀⟩, k₀⟩ := exists_start_map (ℓ 1)
  obtain ⟨-, T₁, ⟨cT₁, cT₁'⟩, hT₁, ⟨σ₁, π₁, hσ₁, hπ₁, d₁⟩, k₁⟩ := exists_word_map ℓ (P - 1) (ℓ 1) (ℓ P)
  obtain ⟨f₀, cf₀, cf₀', i₀, E₀⟩ := exists_end_straight T₀ cT₀ cT₀' hT₀ σ₀ π₀ hσ₀ hπ₀ cg cg'
    fun s a => (dg s a).trans (d₀ s a)
  obtain ⟨f₁, cf₁, cf₁', i₁, E₁⟩ := exists_end_straight T₁ cT₁ cT₁' hT₁ σ₁ π₁ hσ₁ hπ₁ cg₁ cg₁'
    fun s a => (dg' s a).trans (d₁ s a)
  have I : IsotopicMaps f₀ f₁ :=
    isotopicMaps_rules (Y' := OpenPillow) (k := f₁) |>.2.1 (isotopicMaps_rules (Y' := OpenPillow) (k := f₁) |>.1 i₀)
      (isotopicMaps_rules (Y' := OpenPillow) |>.2.1 iso i₁)
  obtain ⟨e₃, ce₃, ce₃', -⟩ := exists_folded_isotopy cf₀ cf₀' I
    (foldOf (M' 1) (foldφ₂ (ℓ 1)) fun s a => a.map (foldτ₂ (ℓ 1) s))
    (foldOf (M' (3 * (P - 1) + 1)) (foldφ₁ (ℓ P)) fun s a => a.map (foldτ₁ (ℓ P) s))
  -- A relation carried over by a homeomorphism.
  have carry : ∀ {Z Y : Type} {r : Z → Z → Prop} (f : Z ≃ Y) (y y' : Y),
      Relation.EqvGen (fun y y' => r (f.symm y) (f.symm y')) y y' ↔ Relation.EqvGen r (f.symm y) (f.symm y') := by
    intro Z Y r f y y'
    constructor
    · intro h
      induction h with
      | rel _ _ h => exact .rel _ _ h
      | refl => exact .refl _
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih ih' => exact ih.trans _ _ _ ih'
    · have : ∀ z z', Relation.EqvGen r z z' →
          Relation.EqvGen (fun y y' => r (f.symm y) (f.symm y')) (f z) (f z') := by
        intro z z' h
        induction h with
        | rel _ _ h => exact .rel _ _ (by rwa [f.symm_apply_apply, f.symm_apply_apply])
        | refl => exact .refl _
        | symm _ _ _ ih => exact ih.symm
        | trans _ _ _ _ _ ih ih' => exact ih.trans _ _ _ ih'
      intro h
      have := this _ _ h
      rwa [f.apply_symm_apply, f.apply_symm_apply] at this
  obtain ⟨e₄⟩ := exists_folded_bridge cT₀ cT₁ hT₀ hT₁ k₀ k₁
    (fun z z' => (carry f₀ z z').trans ((E₀ _ _).trans (by rw [f₀.apply_symm_apply, f₀.apply_symm_apply])))
    (fun z z' => (carry f₁ z z').trans ((E₁ _ _).trans (by rw [f₁.apply_symm_apply, f₁.apply_symm_apply])))
  exact ⟨(e₂.trans e₃).trans e₄.toEquiv, e₄.continuous.comp (ce₃.comp ce₂), ce₂'.comp (ce₃'.comp e₄.symm.continuous)⟩

end QOU.Core.SimplexGluing
