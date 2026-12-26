import QOU.Transcendental.SimplexGluing.EndBall
import QOU.Transcendental.SimplexGluing.WordThick

/-!
# SimplexGluing: the two ends of the space of a 2-bridge word are balls without two arcs

* `Word.exists_ends`: for every 2-bridge word, the space glued from the tetrahedra of the collapsed triangulation,
  without the vertices, is `Z × [0, 1]` with its bottom and its top folded, as in `Word.exists_thick`. And a product
  `Z × [0, 1]` with one end folded in either of the two ways is the ball without two arcs `EndBall`, by a map that is
  given on the other end by a homeomorphism from `Z` to a cylinder without two points.

That the space is the complement of the knot is a separate statement and is not claimed here: the two
homeomorphisms from `Z` to the cylinder are different, and it is still to be shown that they differ by the half
twists of the word.

Archimedean step: T3 `Word.exists_ends`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Point Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The two ends of the space of a 2-bridge word are balls without two arcs.** -/
theorem exists_ends [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (h : w.Mixed one p) :
    ∃ (M : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
      (q : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2)
      (r₀ r₁ : Glue.Space (Glue.rowE w.ell 2) ℝ 2 → Glue.Space (Glue.rowE w.ell 2) ℝ 2 → Prop)
      (e : Glue.Space w.tetGlue ℝ 2 ≃ Folded (fun _ => (1 : ℝ)) r₀ r₁),
      Continuous e ∧ Continuous e.symm ∧ M 2 = Glue.pt (Glue.rowE w.ell 2) ∧
        (∀ k, 2 ≤ k → k ≤ 3 * (p.val - 1) → FlipMaps (Glue.rowF w.ell k) (Glue.rowG w.ell k) (q k)
          (rowNu w.ell M k) (M (k + 1)) ∧ ∀ x x', foot x = foot x' → q k x = q k x') ∧
        (r₀ = foldOf (M 2) (foldφ₀ (w.letter one)) fun s a => a.map (foldτ₀ (w.letter one) s)) ∧
        (r₁ = foldOf (M (3 * (p.val - 1) + 1)) (foldφ₁ (w.letter p)) fun s a => a.map (foldτ₁ (w.letter p) s)) ∧
        ∀ r, r = r₀ ∨ r = r₁ → ∃ f : Glue.Space (Glue.rowE w.ell 2) ℝ 2 ≃ EndCyl, Continuous f ∧ Continuous f.symm ∧
          ∀ r', ∃ g : Folded (fun _ => (1 : ℝ)) r r' ≃ EndBall fun c c' => r' (f.symm c) (f.symm c'),
            Continuous g ∧ Continuous g.symm ∧
              ∀ z h h', g (Quot.mk _ ⟨(z, 1), h⟩) = Quot.mk _ ⟨((f z).1, 1), h'⟩ := by
  obtain ⟨M, q, e, ce, ce', M2, hμ, rμ, pμ, hq⟩ := exists_thick h
  have ho := h.one_val
  have hp := Fin.lt_def.1 h.one_lt
  have e1 : w.ell 1 = w.letter one := by rw [← ho, ell_val]
  have ep : w.ell p.val = w.letter p := ell_val p
  have E2 : Glue.rowE w.ell 2 = Glue.ofFun (Glue.block₂ (w.letter one)) := by rw [← e1]; rfl
  have El : Glue.rowE w.ell (3 * (p.val - 1) + 1) = Glue.ofFun (Glue.block₁ (w.letter p)) := by
    rw [← ep]
    unfold Glue.rowE
    rw [if_neg (by omega), if_pos (by omega), show (3 * (p.val - 1) + 1) / 3 + 1 = p.val by omega]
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
  refine ⟨M, q, _, _, e, ce, ce', M2, hq, by rw [M2], rfl, ?_⟩
  rintro r (rfl | rfl)
  · exact exists_end_ball m2 (by rw [← E2]; exact r2) p2 (endFun_first (w.letter one))
  · exact exists_end_ball hμ (by rw [← El]; exact rμ) pμ (endFun_last (w.letter p))

end Word

end QOU.Core.OctahedralGluing
