import QOU.Transcendental.SimplexGluing.RowThick
import QOU.Transcendental.SimplexGluing.WordFolded

/-!
# SimplexGluing: the tetrahedra of a 2-bridge word form a product with its ends folded

* `Word.exists_thick`: for every 2-bridge word, the space glued from the tetrahedra of the collapsed
  triangulation, without the vertices, is homeomorphic to `Z × [0, 1]` with its bottom and its top folded. Here `Z`
  is a sphere of four triangles without its four vertices, `μ` is the triangulation of `Z` that the flips of the
  word end with, and `M k` are the triangulations in between.

That this space is the complement of the knot is a separate statement and is not claimed here.

Archimedean step: T3 `Word.exists_thick`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Point Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The tetrahedra of a 2-bridge word form a product with its ends folded.** -/
theorem exists_thick [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) :
    ∃ (M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
      (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
      (e : Glue.Space w.tetGlue ℝ 2 ≃ Folded (fun _ => (1 : ℝ))
        (foldOf (Glue.pt (Glue.rowE w.ell 2)) (foldφ₀ (w.letter one)) fun s a => a.map (foldτ₀ (w.letter one) s))
        (foldOf (M (3 * (p.val - 1) + 1)) (foldφ₁ (w.letter p)) fun s a => a.map (foldτ₁ (w.letter p) s))),
      Continuous e ∧ Continuous e.symm ∧ M 2 = Glue.pt (Glue.rowE w.ell 2) ∧
        IsMarked (M (3 * (p.val - 1) + 1)) ∧
        Respects ℝ (Glue.rowE w.ell (3 * (p.val - 1) + 1)) (M (3 * (p.val - 1) + 1)) ∧
        (∀ s, IsProperMap (M (3 * (p.val - 1) + 1) s)) ∧
        ∀ k, 2 ≤ k → k ≤ 3 * (p.val - 1) → FlipMaps (Glue.rowF w.ell k) (Glue.rowG w.ell k) (q k)
          (rowNu w.ell M k) (M (k + 1)) ∧ ∀ x x', foot x = foot x' → q k x = q k x' := by
  obtain ⟨H, μ, e, cH, H0, hμ, rμ, pμ, ce, ce', M, q, M2, rfl, hq⟩ := exists_folded h
  have hop := Fin.lt_def.1 h.one_lt
  have ho := h.one_val
  have e1 : w.ell 1 = w.letter one := by rw [← ho, ell_val]
  have ep : w.ell p.val = w.letter p := ell_val p
  have hmix : ∃ t, 1 < t ∧ t ≤ p.val ∧ w.ell t ≠ w.ell 1 := by
    obtain ⟨i, a, b, c⟩ := h.exists_ne
    have := Fin.lt_def.1 a
    exact ⟨i.val, by omega, Fin.le_def.1 b, by rw [ell_val, e1]; exact c⟩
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
  have key := exists_row_thick (ℓ := w.ell) (P := p.val) (by omega) hmix cH H0
    (fun k a b => (hq k a b).1) (fun k a b x => ((hq k a b).2 x).1) m2 r2 p2 hμ rμ pμ
  rw [e1, ep, M2] at key
  obtain ⟨e', c1, c1'⟩ := key
  -- The two descriptions of the foldings.
  have rel : ∀ x y : Under H,
      ((∃ s a, x.1 = (Glue.pt (Glue.rowE w.ell 2) s a, 0) ∧
          y.1 = (Glue.pt (Glue.rowE w.ell 2) (foldφ₀ (w.letter one) s) (a.map (foldτ₀ (w.letter one) s)), 0)) ∨
        ∃ s a, x.1 = (M (3 * (p.val - 1) + 1) s a, H (M (3 * (p.val - 1) + 1) s a)) ∧
          y.1 = (M (3 * (p.val - 1) + 1) (foldφ₁ (w.letter p) s) (a.map (foldτ₁ (w.letter p) s)),
            H (M (3 * (p.val - 1) + 1) (foldφ₁ (w.letter p) s) (a.map (foldτ₁ (w.letter p) s))))) ↔
      FoldRel H
        (foldOf (Glue.pt (Glue.rowE w.ell 2)) (foldφ₀ (w.letter one)) fun s a => a.map (foldτ₀ (w.letter one) s))
        (foldOf (M (3 * (p.val - 1) + 1)) (foldφ₁ (w.letter p)) fun s a => a.map (foldτ₁ (w.letter p) s)) x y := by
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
  refine ⟨M, q, (e.trans ⟨Quot.map id fun x y => (rel x y).1, Quot.map id fun x y => (rel x y).2,
    by rintro ⟨x⟩; rfl, by rintro ⟨x⟩; rfl⟩).trans e',
    c1.comp ((continuous_quot_lift _ continuous_quot_mk).comp ce),
    ce'.comp ((continuous_quot_lift _ continuous_quot_mk).comp c1'), M2, hμ, rμ, pμ, fun k a b =>
      ⟨(hq k a b).1, fun x => ((hq k a b).2 x).2⟩⟩

end Word

end QOU.Core.OctahedralGluing
