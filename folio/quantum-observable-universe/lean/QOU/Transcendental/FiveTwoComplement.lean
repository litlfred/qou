import QOU.Core.FiveTwoDiagram
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.FiveTwoGluingCriterion
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FiveTwoVolumeProved
import QOU.Transcendental.SimplexGluing.FiveTwoThree
import QOU.Transcendental.SimplexGluing.WordDrawing

/-!
# The complement of the knot `5₂` is three ideal tetrahedra

Draw the standard diagram of the knot `5₂` (`Word.fiveTwo_code`) in the 3-sphere, one half twist for each of its five crossings
(`Word.drawnLink`). The complement of the drawn knot in the unit sphere of `ℝ⁴` is homeomorphic to the space glued from three
ideal tetrahedra of the same shape, with its complete hyperbolic structure (`fiveTwo_complete`). It is also the quotient of `ℍ³` by Riley's
group of the knot, and this quotient has the volume `VOL_5_2`, the sum of the volumes of the three tetrahedra.

**Why.** The octahedra at the five crossings collapse to five tetrahedra, which fill the complement (`Word.exists_drawn_complement`).
Two of the five undo each other, and the other three are the known ones (`exists_three_tetrahedra`). In Riley's coordinates the face
pairings generate his group, and by Poincaré's theorem the tetrahedra tile `ℍ³` (`exists_quotientMap_gluedTets`, `gluedTets_homeomorph`).

Archimedean step: T3 `fiveTwo_complement`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 4.
-- Ref: [riley1972] R. Riley, Parabolic representations of knot groups, I.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations QOU.Core.OctahedralGluing
open QOU.HyperbolicVolume.Angled QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.KnotComplementVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.HyperbolicVolume QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Knot.FiveTwoVolume
open QOU.Core.RileyParabolicRepresentation

/-- The space glued from the three tetrahedra, without the vertices. -/
abbrev Tetrahedra := Glue.Space (Glue.ofGluing ftGluing) ℝ 2

/-- **The complement of the knot `5₂` in the 3-sphere is three ideal tetrahedra**: it is homeomorphic to the space glued from them, which
has a complete hyperbolic structure of finite volume, and their volumes add up to `VOL_5_2`. It is the quotient of `ℍ³` by Riley's
group, and the volume of this quotient is `VOL_5_2`. The knot is drawn by its standard diagram, for any choice `Ψ` of the half twists. -/
theorem fiveTwo_complement {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ s : Bridge ℝ 0 1 Word.fiveTwo.cupSlope.1 Word.fiveTwo.cupSlope.2 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      (∃ (_ : ↥((s '' Word.fiveTwo.drawnLink Ψ)ᶜ) ≃ₜ Tetrahedra) (A : Set (OpenPartialHomeomorph Tetrahedra H3))
        (φ : Fin 3 → Point (Fin 4) ℝ 2 → H3), IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
        (∀ t, IsIdealTet (fun j => Complex.arg (sameShape 3 fiveTwoShape (t, j))) (φ t)) ∧
        (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
        ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal VOL_5_2) ∧
      ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥((s '' Word.fiveTwo.drawnLink Ψ)ᶜ), IsQuotientMap q ∧
        (∀ x y, q x = q y ↔ ∃ γ ∈ rileyGroup₅₂ hu₀, poincareExt (γ : SL2C) x.1 = y.1) ∧
        quotientVolume (rileyGroup₅₂ hu₀) = ENNReal.ofReal VOL_5_2 := by
  obtain ⟨_⟩ : Nonempty (∀ x a b, Decidable (Word.fiveTwo.diagram.CrushedEdge Word.cut x a b)) :=
    have h : ∀ p : Prop, Nonempty (Decidable p) := fun p => by
      by_cases hp : p
      · exact ⟨isTrue hp⟩
      · exact ⟨isFalse hp⟩
    haveI := fun x a b => h (Word.fiveTwo.diagram.CrushedEdge Word.cut x a b)
    inferInstance
  obtain ⟨s, hs, hs', e, he, he'⟩ := Word.exists_drawn_complement Word.fiveTwo_mixed hΨ
  obtain ⟨f, hf, hf'⟩ := exists_three_tetrahedra
  let h : {x // ¬∃ y ∈ Word.fiveTwo.drawnLink Ψ, s y = x} ≃ₜ Tetrahedra :=
    (Homeomorph.mk e he he').symm.trans ⟨f, hf, hf'⟩
  obtain ⟨A, hA, hvol, φ, hφ, hφA⟩ := fiveTwo_complete
  obtain ⟨g, -⟩ := gluedTets_homeomorph D52 D52_conditions
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets D52 D52_conditions
  rw [show D52.pairGroup = rileyGroup₅₂ hu₀ from QOU.Core.RileyPoincareWords.pairGroup₅₂ hu₀] at orb
  refine ⟨⟨s, hs, hs'⟩, ⟨h, A, φ, hA, hvol, hφ, hφA, ?_⟩, h.symm ∘ g.symm ∘ q, ?_, fun x y => ?_, quotientVolume_fiveTwo_proved⟩
  · -- the volumes of the three tetrahedra
    have h0 : fiveTwoShape ≠ 0 := fun h => by
      have := fiveTwoShape_im_pos
      rw [h] at this
      exact this.ne rfl
    have h3 : ∀ t : Fin 3, Complex.arg (sameShape 3 fiveTwoShape (t, 2)) = BlochWignerLobachevsky.tetAngle₃ fiveTwoShape := fun t => by
      change Complex.arg ((fiveTwoShape - 1) / fiveTwoShape) = Complex.arg (1 - 1 / fiveTwoShape)
      rw [sub_div, div_self h0]
    have pos : ∀ t j, 0 < Complex.arg (sameShape 3 fiveTwoShape (t, j)) := fun t j => by
      have hc := D52_conditions
      fin_cases j
      · exact hc.α_pos t
      · exact hc.β_pos t
      · exact (hc.γ_pos t).trans_eq (h3 t).symm
    have one : ∀ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (BlochWignerLobachevsky.BlochWigner_lob fiveTwoShape) := fun t => by
      rw [(vol_range_of_isIdealTet (pos t) (by rw [h3]; exact fiveTwoShape_angles_sum) (hφ t)).2, h3]
      rfl
    rw [Finset.sum_congr rfl fun t _ => one t, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, VOL_5_2,
      ENNReal.ofReal_mul (by norm_num)]
    norm_num
  · exact h.symm.isQuotientMap.comp (g.symm.isQuotientMap.comp hq)
  · rw [← orb]
    exact (h.symm.injective.comp g.symm.injective).eq_iff

end QOU.Core.FiveTwoComplement
