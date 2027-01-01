import QOU.Transcendental.SimplexGluing.Relabel
import QOU.Transcendental.SimplexGluing.TwoThreeMove
import QOU.Transcendental.SimplexGluing.WordDrawing
import QOU.Transcendental.WhiteheadComplement.Tetrahedra

/-!
# The complement of the Whitehead link is four ideal tetrahedra

Draw the standard diagram of the Whitehead link (`Word.whitehead_code`) in the 3-sphere, one half twist for each of its five crossings (`Word.drawnLink`). The complement
of the drawn link in the unit sphere of `ℝ⁴` is homeomorphic to the space `Tetrahedra`, glued from four tetrahedra.

**Why.** The octahedra at the five crossings collapse to five tetrahedra, and these fill the complement (`Word.whitehead_table`, `Word.exists_drawn_complement`). One of
the five is flat in the hyperbolic structure. A 2–3 move removes it, and it does not change the space (`whitehead_isMove`, `Glue.IsMove.exists_homeomorph`).

Archimedean step: T3 `whitehead_complement`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.3.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadComplement

open QOU.Core.SimplexGluing QOU.Core.OctahedralGluing

/-- **The complement of the Whitehead link in the 3-sphere is glued from four tetrahedra.** The link is drawn by its standard diagram, for any choice `Ψ` of the half
twists. -/
theorem whitehead_complement {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ s : Bridge ℝ 0 1 Word.whitehead.cupSlope.1 Word.whitehead.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (↥((s '' Word.whitehead.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra) := by
  obtain ⟨_⟩ : Nonempty (∀ x a b, Decidable (Word.whitehead.diagram.CrushedEdge Word.cut x a b)) :=
    have h : ∀ p : Prop, Nonempty (Decidable p) := fun p => by
      by_cases hp : p
      · exact ⟨isTrue hp⟩
      · exact ⟨isFalse hp⟩
    haveI := fun x a b => h (Word.whitehead.diagram.CrushedEdge Word.cut x a b)
    inferInstance
  obtain ⟨s, hs, hs', e, he, he'⟩ := Word.exists_drawn_complement Word.whitehead_mixed hΨ
  obtain ⟨e₁, he₁⟩ := Word.whitehead_table
  obtain ⟨f₁, c₁, c₁', -⟩ := he₁.exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₂, c₂, c₂', -⟩ := (Glue.isIso_ofSplit (m := 2) (k := 3) fiveGluing).exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₃, c₃, c₃', -⟩ := whitehead_isMove.exists_homeomorph (θ := 2 / 3) (by norm_num)
  obtain ⟨f₄, c₄, c₄', -⟩ := (Glue.isIso_ofSplit (m := 2) (k := 2) whGluing).exists_homeomorph (R := ℝ) (c := 2)
  let h : {x // ¬∃ y ∈ Word.whitehead.drawnLink Ψ, s y = x} ≃ₜ Tetrahedra :=
    (Homeomorph.mk e he he').symm.trans ((Homeomorph.mk f₁ c₁ c₁').trans ((Homeomorph.mk f₂ c₂ c₂').symm.trans
      ((Homeomorph.mk f₃ c₃ c₃').trans (Homeomorph.mk f₄ c₄ c₄'))))
  exact ⟨⟨s, hs, hs'⟩, ⟨h⟩⟩

end QOU.Core.WhiteheadComplement
