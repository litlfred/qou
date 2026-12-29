import QOU.Transcendental.FigureEightComplement.Tetrahedra
import QOU.Transcendental.SimplexGluing.WordDrawing
import QOU.Transcendental.SimplexGluing.Relabel
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolumeProved

/-!
# The complement of the figure-eight knot is two regular ideal tetrahedra

Draw the standard diagram of the figure-eight knot (`Word.figureEight_opp`) in the 3-sphere, one half twist for each of its four crossings
(`Word.drawnLink`). The complement of the drawn knot in the unit sphere of `ℝ⁴` is homeomorphic to the space glued from two regular
ideal tetrahedra, with its complete hyperbolic structure (`tetrahedra_hyperbolic`). It is also the quotient of `ℍ³` by Riley's group of
the knot, and this quotient has the volume `2 Cl₂(π/3)`.

**Why.** The octahedra at the four crossings collapse to two tetrahedra, and these fill the complement (`Word.figureEight_table`,
`Word.exists_drawn_complement`). In Riley's coordinates the face pairings generate his group, and by Poincaré's theorem the tetrahedra
tile `ℍ³` (`exists_quotientMap_gluedTets`, `gluedTets_homeomorph`).

Archimedean step: T3 `figureEight_complement`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.1 and Chapter 4.
-- Ref: [riley1972] R. Riley, Parabolic representations of knot groups, I.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations QOU.Core.OctahedralGluing
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.KnotComplementVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.HyperbolicVolume QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets

/-- **The complement of the figure-eight knot in the 3-sphere is two regular ideal tetrahedra**: it is homeomorphic to the space glued
from them, which has a complete hyperbolic structure of finite volume, and their volumes add up to `2 Cl₂(π/3)`. It is the quotient of
`ℍ³` by Riley's group, and the volume of this quotient is `2 Cl₂(π/3)`. The knot is drawn by its standard diagram, for any choice `Ψ` of
the half twists. -/
theorem figureEight_complement {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ s : Bridge ℝ 0 1 Word.figureEight.cupSlope.1 Word.figureEight.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      (∃ (_ : ↥((s '' Word.figureEight.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra) (A : Set (OpenPartialHomeomorph Tetrahedra H3))
        (φ : Fin 2 → Point (Fin 4) ℝ 2 → H3), IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
        (∀ t, IsIdealTet (fun _ => Real.pi / 3) (φ t)) ∧
        (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
        ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3))) ∧
      ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥((s '' Word.figureEight.drawnLink Ψ)ᶜ), IsQuotientMap q ∧
        (∀ x y, q x = q y ↔ ∃ γ ∈ rileyGroup₄₁, poincareExt (γ : SL2C) x.1 = y.1) ∧
        quotientVolume rileyGroup₄₁ = ENNReal.ofReal (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  obtain ⟨_⟩ : Nonempty (∀ x a b, Decidable (Word.figureEight.diagram.CrushedEdge Word.cut x a b)) :=
    have h : ∀ p : Prop, Nonempty (Decidable p) := fun p => by
      by_cases hp : p
      · exact ⟨isTrue hp⟩
      · exact ⟨isFalse hp⟩
    haveI := fun x a b => h (Word.figureEight.diagram.CrushedEdge Word.cut x a b)
    inferInstance
  obtain ⟨s, hs, hs', e, he, he'⟩ := Word.exists_drawn_complement Word.figureEight_mixed hΨ
  obtain ⟨e₁, he₁⟩ := Word.figureEight_table
  obtain ⟨f, hf, hf', -⟩ := he₁.exists_homeomorph (R := ℝ) (c := 2)
  let h : {x // ¬∃ y ∈ Word.figureEight.drawnLink Ψ, s y = x} ≃ₜ Tetrahedra :=
    (Homeomorph.mk e he he').symm.trans ⟨f, hf, hf'⟩
  obtain ⟨g, -⟩ := gluedTets_homeomorph D41 D41_conditions
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets D41 D41_conditions
  rw [show D41.pairGroup = rileyGroup₄₁ from QOU.Core.RileyPoincareWords.pairGroup₄₁ omega_sq_add] at orb
  refine ⟨⟨s, hs, hs'⟩, ⟨h, tetrahedra_hyperbolic⟩, h.symm ∘ g.symm ∘ q, ?_, fun x y => ?_,
    quotientVolume_figureEight_proved⟩
  · exact h.symm.isQuotientMap.comp (g.symm.isQuotientMap.comp hq)
  · rw [← orb]
    exact (h.symm.injective.comp g.symm.injective).eq_iff

end QOU.Core.FigureEightComplement
