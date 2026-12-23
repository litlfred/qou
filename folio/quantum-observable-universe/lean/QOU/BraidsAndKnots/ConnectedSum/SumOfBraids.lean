/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.Words
import QOU.BraidsAndKnots.ConnectedSum.MoveStrand

set_option autoImplicit false

/-!
# Every connected sum of closed braids is the closure of a split braid word

`isConnectedSum_closureLink` closes the split word of `w₁` and `w₂` to *a* connected sum of the
closures. Here is the converse: **every** connected sum of two closed braids is Δ-equivalent to the
closure of `splitWord w₁ w₂`, for words `w₁`, `w₂` whose closures are the two summands
(`exists_splitWord_of_isConnectedSum`).

Let a plane split `M` into `M₁` and `M₂`, and let the closed braids of `w₁` and `w₂` be
Δ-equivalent to `M₁` and `M₂`. The edge that closes `M₁` corresponds to a closing arc of `w₁`
(`exists_marked_arc`), and we may choose `w₁` so that this is the arc of its last strand
(`exists_word_last`); likewise for `M₂` and the first strand of `w₂`. The closure of
`splitWord w₁ w₂` is split by a plane into the same two links with the same marked edges, and a
connected sum depends only on its two marked summands (`SplitAt.unique`).

That every link is a closed braid is Alexander's theorem. It is a hypothesis on the two summands
here, not an assumption of the file.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid PolygonalLink

/-- **A split link with marked summands `w₁` and `w₂` is the closure of the split word.** -/
theorem deltaEquiv_splitWord {k b : ℕ} (w₁ : BraidWord (k + 1)) (w₂ : BraidWord (b + 1))
    {M M₁ M₂ : PolygonalLink ℝ (Fin 3 → ℝ)} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {p q : Fin 3 → ℝ}
    (h : SplitAt φ c p q M M₁ M₂)
    (H₁ : HostEquiv M₁ q p
      ((padBraid w₁ (2 * w₁.length + 1) (by omega)).genClosure (padBraid_distinct _ _ _))
        ((padBraid w₁ (2 * w₁.length + 1) (by omega)).closeS (Fin.last k))
        ((padBraid w₁ (2 * w₁.length + 1) (by omega)).closeT (Fin.last k)))
    (H₂ : HostEquiv M₂ p q
      ((padBraid w₂ (2 * w₂.length + 1) (by omega)).genClosure (padBraid_distinct _ _ _))
        ((padBraid w₂ (2 * w₂.length + 1) (by omega)).closeS 0)
        ((padBraid w₂ (2 * w₂.length + 1) (by omega)).closeT 0)) :
    DeltaEquiv M (closureLink (splitWord w₁ w₂)) := by
  obtain ⟨L, L₁, L₂, φ', c', p', q', e, hs, -, -, K₁, K₂⟩ := exists_splitAt_splitWord w₁ w₂
  exact Relation.EqvGen.trans _ _ _
    (h.unique (by simp) hs (H₁.trans K₁) (H₂.trans K₂)) (Relation.EqvGen.symm _ _ e)

/-- A marked closed braid, with the marked strand last. -/
theorem exists_marked_last {n : ℕ} {L : PolygonalLink ℝ (Fin 3 → ℝ)} {w : BraidWord n}
    (h : DeltaEquiv L (closureLink w)) {x y : Fin 3 → ℝ} (hab : (x, y) ∈ L.dedges) :
    ∃ (k : ℕ) (w' : BraidWord (k + 1)), DeltaEquiv L (closureLink w') ∧
      HostEquiv L x y ((padBraid w' (2 * w'.length + 1) (by omega)).genClosure
        (padBraid_distinct w' _ _)) ((padBraid w' (2 * w'.length + 1) (by omega)).closeS (Fin.last k))
        ((padBraid w' (2 * w'.length + 1) (by omega)).closeT (Fin.last k)) := by
  obtain ⟨k, u, r, h1, h2, h3⟩ := exists_marked_arc h hab
  by_cases hu : u = []
  · obtain rfl := h2 hu
    obtain rfl : r = Fin.last 0 := Fin.ext (by simp)
    exact ⟨0, u, h1, h3⟩
  · obtain ⟨u', hu', a, a'⟩ := exists_word_last u hu r
    exact ⟨k, u', Relation.EqvGen.trans _ _ _ h1 a,
      h3.trans ((((strandEquiv_padBraid u hu _ _).2 r).symm.trans a').trans
        ((strandEquiv_padBraid u' hu' _ _).2 _))⟩

/-- A marked closed braid, with the marked strand first. -/
theorem exists_marked_first {n : ℕ} {L : PolygonalLink ℝ (Fin 3 → ℝ)} {w : BraidWord n}
    (h : DeltaEquiv L (closureLink w)) {x y : Fin 3 → ℝ} (hab : (x, y) ∈ L.dedges) :
    ∃ (k : ℕ) (w' : BraidWord (k + 1)), DeltaEquiv L (closureLink w') ∧
      HostEquiv L x y ((padBraid w' (2 * w'.length + 1) (by omega)).genClosure
        (padBraid_distinct w' _ _)) ((padBraid w' (2 * w'.length + 1) (by omega)).closeS 0)
        ((padBraid w' (2 * w'.length + 1) (by omega)).closeT 0) := by
  obtain ⟨k, u, r, h1, h2, h3⟩ := exists_marked_arc h hab
  by_cases hu : u = []
  · obtain rfl := h2 hu
    obtain rfl : r = 0 := Fin.ext (by simp)
    exact ⟨0, u, h1, h3⟩
  · obtain ⟨u', hu', a, a'⟩ := exists_word_first u hu r
    exact ⟨k, u', Relation.EqvGen.trans _ _ _ h1 a,
      h3.trans ((((strandEquiv_padBraid u hu _ _).2 r).symm.trans a').trans
        ((strandEquiv_padBraid u' hu' _ _).2 _))⟩

/-- **Every connected sum of two closed braids is the closure of a split braid word**, whose two
words close to the two summands. -/
theorem exists_splitWord_of_isConnectedSum {n₁ n₂ : ℕ} {L L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h : IsConnectedSum L L₁ L₂) {v₁ : BraidWord n₁} {v₂ : BraidWord n₂}
    (h₁ : DeltaEquiv L₁ (closureLink v₁)) (h₂ : DeltaEquiv L₂ (closureLink v₂)) :
    ∃ (k b : ℕ) (w₁ : BraidWord (k + 1)) (w₂ : BraidWord (b + 1)),
      DeltaEquiv L₁ (closureLink w₁) ∧ DeltaEquiv L₂ (closureLink w₂) ∧
        DeltaEquiv L (closureLink (splitWord w₁ w₂)) := by
  obtain ⟨M, M₁, M₂, e, e₁, e₂, hs⟩ := h
  obtain ⟨φ, c, p, q, hs⟩ := planeSplit_iff.1 hs
  obtain ⟨k, w₁, a₁, H₁⟩ := exists_marked_last
    (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ e₁) h₁) hs.mem₁
  obtain ⟨b, w₂, a₂, H₂⟩ := exists_marked_first
    (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ e₂) h₂) hs.mem₂
  exact ⟨k, b, w₁, w₂, Relation.EqvGen.trans _ _ _ e₁ a₁, Relation.EqvGen.trans _ _ _ e₂ a₂,
    Relation.EqvGen.trans _ _ _ e (deltaEquiv_splitWord w₁ w₂ hs H₁ H₂)⟩

end GeomBraid

end QOU.MathlibExt.PL
