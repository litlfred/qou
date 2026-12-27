import QOU.Transcendental.BorromeanComplement.ClosedBraid
import QOU.Transcendental.BorromeanComplement.OctahedraConditions
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanVolume

/-!
# The Borromean quotient of hyperbolic space is the complement of the rings

Let `Γ` be the image of the holonomy of the Borromean group in `SL(2, ℂ)`. There is a quotient map from `ℍ³` to the complement of the closed
braid `(σ₀ σ₁⁻¹)³` in the 3-sphere, and its fibres are the orbits of `Γ`. So `ℍ³ / Γ` is homeomorphic to the complement, and its volume
is `8 G`.

**Why.** The complement is glued from two octahedra, that is, from the eight tetrahedra of `octGluing` (`exists_octahedra`). These
tetrahedra are placed in `ℍ³` with pairings that generate `Γ` (`octPairGroup`), and Poincaré's conditions hold (`DOct_conditions`). So
the placed tetrahedra tile `ℍ³` under `Γ`, and the quotient is the glued space.

Archimedean step: T3 `borromean_quotient`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.BorromeanGluing QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.Archimedean.KnotComplementPoincare
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume QOU.Core.QuaternionPoincare
open Set QOU.Core.PolygonMoves QOU.Core.SimplexGluing QOU.MathlibExt.PL.GeomBraid QOU.HyperbolicVolume.Angled QOU.FluidDynamics Topology

/-- The pairings of the two placed octahedra generate the Borromean group. -/
theorem DOct_pairGroup : DOct.pairGroup = borromeanGroup := by
  rw [borromeanGroup, borromeanHolonomyOver, MonoidHom.range_comp, ← octPairGroup, MonoidHom.map_closure, ← Set.range_comp]
  rfl

/-- **The Borromean complement.** The closed braid `(σ₀ σ₁⁻¹)³` is the Borromean rings. Its complement in the 3-sphere is two ideal
octahedra with a complete hyperbolic structure of volume `8 G`, and it is the quotient of `ℍ³` by the Borromean group. -/
theorem borromean_quotient :
    ((∃ h : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ), h '' (closureLink braidWord).carrier = rings ℝ) ∧
      ∃ (_ : braidCompl ≃ₜ Octahedra) (A : Set (OpenPartialHomeomorph Octahedra H3)) (φ : Fin 8 → Point (Fin 4) ℝ 2 → H3),
        IsHyperbolicAtlas A ∧ IsCompleteAtlasOfFiniteVolume A ∧
        (∀ t, IsIdealTet ![Real.pi / 2, Real.pi / 4, Real.pi / 4] (φ t)) ∧
        (∀ e ∈ A, ∀ t x, Glue.pt _ t x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ t y) = g (φ t y)) ∧
        ∑ t, H3.vol (Set.range (φ t)) = ENNReal.ofReal (8 * ClausenFunctionMathlibFiller.Catalan_constant)) ∧
    ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → braidCompl, IsQuotientMap q ∧
      (∀ x y, q x = q y ↔ ∃ γ ∈ borromeanGroup, poincareExt (γ : SL2C) x.1 = y.1) ∧
      quotientVolume borromeanGroup = ENNReal.ofReal (8 * ClausenFunctionMathlibFiller.Catalan_constant) := by
  refine ⟨closedBraid_hyperbolic, ?_⟩
  obtain ⟨-, h, -⟩ := closedBraid_hyperbolic
  obtain ⟨g, -⟩ := gluedTets_homeomorph DOct DOct_conditions
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets DOct DOct_conditions
  rw [DOct_pairGroup] at orb
  refine ⟨h.symm ∘ g.symm ∘ q, h.symm.isQuotientMap.comp (g.symm.isQuotientMap.comp hq), fun x y => ?_, quotientVolume_borromean⟩
  rw [← orb]
  exact (h.symm.injective.comp g.symm.injective).eq_iff

end QOU.Core.BorromeanComplement
