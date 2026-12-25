import QOU.Transcendental.BraidKnotOctonion.PLPerturb.EventuallyDeltaEquivRealizes
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.EventuallyReachesPolyOf

/-!
# `PLPerturb`, step 5 of 5: `deltaEquiv_of_preconnected`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPerturb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deltaEquiv_of_preconnected
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink

variable {L₀ : PolygonalLink ℝ E} {N : Fin L₀.k → ℕ}
variable {X : Type*} [TopologicalSpace X] {x₀ : X}


/-- **Polygonal links joined by a path of polygonal links are Δ-equivalent.** Let the vertex
lists `V x i` depend continuously on `x` in a preconnected space, with a polygonal link
realizing them at every `x`. Then any two such links are Δ-equivalent. With `X = [0, 1]` this
is the classical statement that an isotopy through polygonal links with a fixed number of
vertices is a sequence of Δ-moves. -/
theorem deltaEquiv_of_preconnected [PreconnectedSpace X] {k : ℕ} {N : Fin k → ℕ}
    (V : X → (i : Fin k) → Fin (N i + 3) → E) (hV : ∀ i, Continuous fun x => V x i)
    (hreal : ∀ x, ∃ L, Realizes (V x) L) (x y : X) {L L' : PolygonalLink ℝ E}
    (hL : Realizes (V x) L) (hL' : Realizes (V y) L') : DeltaEquiv L L' := by
  let P : X → X → Prop := fun x y =>
    ∀ L L' : PolygonalLink ℝ E, Realizes (V x) L → Realizes (V y) L' → DeltaEquiv L L'
  have hloc : ∀ x, ∀ᶠ y in 𝓝 x, P x y := fun x => by
    obtain ⟨L₀, h₀⟩ := hreal x
    filter_upwards [eventually_deltaEquiv_realizes V hV h₀] with y hy
    intro L L' hL hL'
    have hLL : DeltaEquiv L₀ L := by
      -- two realizations of the same vertex data are equal
      obtain ⟨hk, hc⟩ := h₀
      obtain ⟨hk', hc'⟩ := hL
      have : L₀ = L := ext' (hk.symm.trans hk') fun i => by
        have := hc' (Fin.cast hk.symm i)
        rw [Fin.cast_cast] at this
        rw [this, ← hc (Fin.cast hk.symm i), Fin.cast_cast]
        simp
      exact this ▸ Relation.EqvGen.refl _
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ hLL) (hy L' hL')
  have htrans : ∀ ⦃x y z⦄, P x y → P y z → P x z := fun x y z hxy hyz L L'' hL hL'' => by
    obtain ⟨L', hL'⟩ := hreal y
    exact Relation.EqvGen.trans _ _ _ (hxy L L' hL hL') (hyz L' L'' hL' hL'')
  have hsymm : Symmetric P := fun x y hxy L L' hL hL' =>
    Relation.EqvGen.symm _ _ (hxy L' L hL' hL)
  haveI : Std.Symm P := ⟨fun _ _ h => hsymm h⟩
  exact PreconnectedSpace.induction₂ P hloc ⟨fun _ _ _ h1 h2 => htrans h1 h2⟩ x y L L' hL hL'


end PolygonalLink
end QOU.MathlibExt.PL
