import QOU.Transcendental.SimplexGluing.FoldedBridge
import QOU.Transcendental.SimplexGluing.FoldedIsotopy
import QOU.Transcendental.SimplexGluing.WordMap
import QOU.Transcendental.SimplexGluing.WordThick

/-!
# SimplexGluing: the tetrahedra of a 2-bridge word fill the complement of four closed-up strands

* `Word.exists_bridge`: for every 2-bridge word, the space glued from the tetrahedra of the collapsed triangulation,
  without the vertices, is homeomorphic to `Bridge ℝ 1 (-1) m n` without its link. Here `Bridge ℝ 1 (-1) m n` is the
  product of the pillowcase with `[0, 1]`, in which the curves `x - y = const` of the bottom and the curves
  `m x + n y = const` of the top are collapsed to points, the link is the union of the four strands over the corners,
  and the slope `(m, n)` is computed from the word by `wordSlope`.

That `Bridge ℝ 1 (-1) m n` is the 3-sphere is a separate statement and is not claimed here.

Archimedean step: T3 `Word.exists_bridge`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Point Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The tetrahedra of a 2-bridge word fill the complement of four closed-up strands.** -/
theorem exists_bridge [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) :
    ∃ e : Glue.Space w.tetGlue ℝ 2 ≃ {y : Bridge ℝ 1 (-1) (wordSlope w.ell (p.val - 1) (lastSlope (w.letter p))).1
        (wordSlope w.ell (p.val - 1) (lastSlope (w.letter p))).2 // ¬y.IsLink}, Continuous e ∧ Continuous e.symm := by
  obtain ⟨M, q, e, ce, ce', M2, -, -, -, hq⟩ := exists_thick h
  have ho := h.one_val
  have hp := Fin.lt_def.1 h.one_lt
  have e1 : w.ell 1 = w.letter one := by rw [← ho, ell_val]
  have ep : w.ell p.val = w.letter p := ell_val p
  have hS : (Glue.rowE w.ell 2).IsSurf := by
    obtain ⟨⟨n1, d1, e1⟩, ⟨n2, d2, e2⟩, -⟩ := Glue.chain_block (w.ell 1)
    change (Glue.ofFun (Glue.block₂ (w.ell 1))).IsSurf
    rw [← e2]
    exact ((e1 ▸ Glue.chain_isSurf.flip n1 d1 : (Glue.ofFun (Glue.block₁ (w.ell 1))).IsSurf).relab _).flip n2 d2
  have r2 : Respects ℝ (Glue.rowE w.ell 2) (Glue.pt (Glue.rowE w.ell 2) (c := 2)) := fun s k s' σ e a ha =>
    Quot.sound (Relation.EqvGen.rel _ _ (.mk e ha))
  have m2 : IsMarked (Glue.pt (Glue.rowE w.ell 2) (R := ℝ) (c := 2)) := hS.isMarked
    (fun s a s' a' => Glue.isOpen_nbhdSet.1 s s' a a') (by rintro ⟨s, a⟩; exact ⟨s, a, rfl⟩)
  have p2 : ∀ s, IsProperMap (Glue.pt (Glue.rowE w.ell 2) (R := ℝ) (c := 2) s) := fun s => by
    obtain ⟨h1, h2, h3⟩ := Glue.isClosedMap_pt (c := 2) (Glue.rowE w.ell 2) s
    exact isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨h1, h2, fun y => (h3 y).isCompact⟩
  rw [← M2] at m2 r2 p2
  obtain ⟨g, g', cg, cg', c1, c1', iso, dg, dg'⟩ := exists_row_drawing (ℓ := w.ell) (p := p.val) (by omega) m2 r2 p2 hq
  rw [e1] at dg
  rw [ep] at dg'
  obtain ⟨⟨T₀, ⟨cT₀, cT₀'⟩, hT₀, ⟨σ₀, π₀, hσ₀, hπ₀, d₀⟩, k₀⟩, T₁, ⟨cT₁, cT₁'⟩, hT₁, ⟨σ₁, π₁, hσ₁, hπ₁, d₁⟩, k₁⟩ :=
    exists_word_map w.ell (p.val - 1) (w.letter one) (w.letter p)
  obtain ⟨f₀, cf₀, cf₀', i₀, E₀⟩ := exists_end_straight T₀ cT₀ cT₀' hT₀ σ₀ π₀ hσ₀ hπ₀ cg cg'
    fun s a => (dg s a).trans (d₀ s a)
  obtain ⟨f₁, cf₁, cf₁', i₁, E₁⟩ := exists_end_straight T₁ cT₁ cT₁' hT₁ σ₁ π₁ hσ₁ hπ₁ c1 c1'
    fun s a => (dg' s a).trans (d₁ s a)
  rw [M2] at E₀
  have I : IsotopicMaps f₀ f₁ :=
    isotopicMaps_rules (Y' := OpenPillow) (k := f₁) |>.2.1 (isotopicMaps_rules (Y' := OpenPillow) (k := f₁) |>.1 i₀)
      (isotopicMaps_rules (Y' := OpenPillow) |>.2.1 iso i₁)
  obtain ⟨e₂, ce₂, ce₂', -⟩ := exists_folded_isotopy cf₀ cf₀' I
    (foldOf (Glue.pt (Glue.rowE w.ell 2)) (foldφ₀ (w.letter one)) fun s a => a.map (foldτ₀ (w.letter one) s))
    (foldOf (M (3 * (p.val - 1) + 1)) (foldφ₁ (w.letter p)) fun s a => a.map (foldτ₁ (w.letter p) s))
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
  obtain ⟨e₃⟩ := exists_folded_bridge cT₀ cT₁ hT₀ hT₁ k₀ k₁
    (fun z z' => (carry f₀ z z').trans ((E₀ _ _).trans (by rw [f₀.apply_symm_apply, f₀.apply_symm_apply])))
    (fun z z' => (carry f₁ z z').trans ((E₁ _ _).trans (by rw [f₁.apply_symm_apply, f₁.apply_symm_apply])))
  exact ⟨(e.trans e₂).trans e₃.toEquiv, e₃.continuous.comp (ce₂.comp ce), ce'.comp (ce₂'.comp e₃.symm.continuous)⟩

end Word

end QOU.Core.OctahedralGluing
