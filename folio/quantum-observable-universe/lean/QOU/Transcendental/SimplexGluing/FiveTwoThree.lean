import QOU.Core.FiveTwoStack
import QOU.Core.TwoBridgeKnot
import QOU.Transcendental.SimplexGluing.BridgeIsotopy
import QOU.Transcendental.SimplexGluing.StackBridge
import QOU.Transcendental.SimplexGluing.WordBridge

/-!
# SimplexGluing: the diagram of `5₂` gives the three tetrahedra of its hyperbolic structure

* `exists_three_tetrahedra`: the space glued from the tetrahedra of the collapsed triangulation of the diagram `0 0 0 1 1` of the
  knot `5₂` is homeomorphic to the space glued from the three tetrahedra of `ftGluing`.

**Why.** The collapsed triangulation has five tetrahedra. Two of them are flips that undo each other, because the first two
letters after the first one are equal. The other three are the row of `QOU.Core.FiveTwoStack`. Both spaces are the pillowcase times
`[0, 1]` with the curves of one slope collapsed at each end, without the link. The slopes are `(1, -1)` and those of the word `0 0 1` for
the diagram, and `(2, -1)` and those of the word `0 1` for the three tetrahedra. The shear `(x, y) ↦ (x, y - x)` takes the second pair of
slopes to the first.

Archimedean step: T3 `exists_three_tetrahedra`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open QOU.Core.OctahedralGluing QOU.Core.RileyIdealTriangulations QOU.Core.FiveTwoStack Point

/-- **The diagram of `5₂` gives the three tetrahedra of its hyperbolic structure.** -/
theorem exists_three_tetrahedra
    [∀ x a b, Decidable (Word.fiveTwo.diagram.CrushedEdge Word.cut x a b)] :
    ∃ e : Glue.Space Word.fiveTwo.tetGlue ℝ 2 ≃ Glue.Space (Glue.ofGluing ftGluing) ℝ 2, Continuous e ∧ Continuous e.symm := by
  have hv : Fits fun t p => Glue.pt (R := ℝ) (c := 2) (Glue.ofGluing ftGluing) t p := fun t k t' σ e p hp =>
    Quot.sound (Relation.EqvGen.rel _ _ (.mk e hp))
  obtain ⟨a, ca, ca'⟩ := exists_stack_bridge (G := Glue.ofGluing ftGluing) (ℓ := stackLetters) (P := 2) le_rfl
    ⟨2, by decide, le_rfl, by decide⟩ (n := stackTet) (α := stackPerm) (by decide)
    (fun t => ⟨t.val, t.isLt, by revert t; decide⟩) (stack_flip hv) (stack_respects hv) (stack_start hv) (stack_end hv)
    fun Y u W hF h₀ h₁ => stack_only u W hF h₀ h₁
  obtain ⟨b, cb, cb'⟩ := Word.exists_bridge Word.fiveTwo_mixed
  -- The shear.
  let f : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (x.1, x.2 - x.1), fun x => (x.1, x.2 + x.1), fun x => Prod.ext rfl (sub_add_cancel _ _),
    fun x => Prod.ext rfl (add_sub_cancel_right _ _)⟩
  have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  obtain ⟨T, cT, cT', hT, -, hk⟩ := exists_pillow_map f (c1.prodMk (c2.sub c1)) (c1.prodMk (c2.add c1))
    (by
      rintro x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact ⟨m, n - m, .inl ⟨h1, by change y.2 - y.1 = x.2 - x.1 + _; rw [h1, h2]; push_cast; ring⟩⟩
      · exact ⟨m, n - m, .inr ⟨h1, by change y.2 - y.1 = -(x.2 - x.1) + _; rw [h1, h2]; push_cast; ring⟩⟩)
    (by
      rintro x y ⟨m, n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
      · exact ⟨m, n + m, .inl ⟨h1, by change y.2 + y.1 = x.2 + x.1 + _; rw [h1, h2]; push_cast; ring⟩⟩
      · exact ⟨m, n + m, .inr ⟨h1, by change y.2 + y.1 = -(x.2 + x.1) + _; rw [h1, h2]; push_cast; ring⟩⟩)
    (fun x => by
      rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
      constructor
      · rintro ⟨m, n, e⟩
        refine ⟨m, n + m, ?_⟩
        rw [← f.symm_apply_apply x, e]
        exact Prod.ext rfl (by push_cast; rfl)
      · rintro ⟨m, n, rfl⟩
        exact ⟨m, n - m, Prod.ext rfl (by push_cast; rfl)⟩)
  obtain ⟨s, cs, cs', hs⟩ := exists_bridge_isotopy (fun _ => T) (cT.comp continuous_snd) (cT'.comp continuous_snd)
    (j := (1, -1)) (j' := startSlope (stackLetters 1))
    (k := wordSlope Word.fiveTwo.ell ((3 : Fin 5).val - 1) (lastSlope (Word.fiveTwo.letter 3)))
    (k' := wordSlope stackLetters (2 - 1) (lastSlope (stackLetters 2)))
    (hk _ _ fun x => by
      change ((1 : ℤ) : ℝ) * x.1 + ((-1 : ℤ) : ℝ) * (x.2 - x.1) = ((2 : ℤ) : ℝ) * x.1 + ((-1 : ℤ) : ℝ) * x.2
      push_cast; ring)
    (hk _ _ fun x => by
      rw [show wordSlope Word.fiveTwo.ell ((3 : Fin 5).val - 1) (lastSlope (Word.fiveTwo.letter 3)) = (5, 2) by decide,
        show wordSlope stackLetters (2 - 1) (lastSlope (stackLetters 2)) = (3, 2) by decide]
      change ((5 : ℤ) : ℝ) * x.1 + ((2 : ℤ) : ℝ) * (x.2 - x.1) = ((3 : ℤ) : ℝ) * x.1 + ((2 : ℤ) : ℝ) * x.2
      push_cast; ring)
  have link : ∀ y, y.IsLink ↔ (s y).IsLink := fun y => by
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, (hT x.1.1).2 hx, (hs x).symm⟩
    · rintro ⟨x, hx, e⟩
      refine ⟨underMap (fun _ => T.symm) x, (hT _).1 (by
        change (T (T.symm x.1.1)).IsCorner; rwa [T.apply_symm_apply]), s.injective ?_⟩
      rw [hs, ← e]
      exact congrArg _ (Subtype.ext (Prod.ext (T.apply_symm_apply _) rfl))
  let s' := s.subtypeEquiv (p := fun y => ¬y.IsLink) (q := fun y => ¬y.IsLink) fun y => not_congr (link y)
  have h1 : Continuous s' := (cs.comp continuous_subtype_val).subtype_mk _
  have h2 : Continuous s'.symm := (cs'.comp continuous_subtype_val).subtype_mk _
  exact ⟨(b.trans s'.symm).trans a.symm, ca'.comp (h2.comp cb), cb'.comp (h1.comp ca)⟩

end QOU.Core.SimplexGluing
