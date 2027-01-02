import QOU.Core.LayeredGluing.RRLLWord
import QOU.Transcendental.LayeredGluing.WordBraidAxis
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterPoincare
import QOU.Transcendental.SimplexGluing.Relabel

/-!
# `ℍ³ / Γ_V` is the complement of the closed braid `V = σ₁σ₂⁻¹` with its axis

**Theorem (`gammaV_braid_axis`).** Let the letters `R`, `L` act on the pillowcase by half twists `Ψ`. Do `R` and then `L`: the three corners
other than `(0, 0)` run through a closed 3-braid in the 3-sphere (`closedBraid`). There is a quotient map from `ℍ³` onto the complement of this
closed braid and its axis, and its fibres are exactly the orbits of `ΓVℂ`.

**Why.** The layered triangulation of the cyclic word `RL` triangulates this complement (`word_braid_axis`). Its four tetrahedra are the gluing
`vlGluing`, after renaming the tetrahedra and their vertices (`rl_isIso_vlGluing`, a finite check). Placed as the regular ideal tetrahedra `DV`,
the four tile `ℍ³` by Poincaré's theorem, and the face pairings generate `ΓVℂ` (`exists_quotientMap_gluedTets`, `gluedTets_homeomorph`, `vl_pairs`).

The half twists `R`, `L` end at the shears `[[1, 1], [0, 1]]` and `[[1, 0], [1, 1]]` (`HalfTwists.shear`). Under the standard map from `B₃` onto
`PSL(2, ℤ)` these are the images of `σ₁` and `σ₂⁻¹`, so the braid is `V = σ₁σ₂⁻¹` and the complement is the mapping torus `M_V` of the letter `V`.

Archimedean step: T3 `gammaV_braid_axis`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (closed 3-braids with their axis).
-- Ref: [ratcliffe] §11.2 (Poincaré's theorem).
-/

set_option autoImplicit false

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyMappingTorusLetterGluing QOU.Core.LayeredGluing QOU.Core.SimplexGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.IdealPoincareGlobalStep Topology
open QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core MathlibExt.CircleComplement

/-- **`ℍ³ / Γ_V` is the complement of the closed braid `RL` with its axis in the 3-sphere.** -/
theorem gammaV_braid_axis {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ)
    (e : {z : Pillowcase ℝ // z ≠ Pillowcase.mk (0, 0)} ≃ₜ ℂ) :
    ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → {x : Metric.sphere (0 : WithLp 2 (ℂ × ℂ)) 1 //
        x ∉ greatCircle ∪ closedBraid e fun t => wordTwist Ψ (fun i => (![true, false] : Fin 2 → Bool) (lay 1 (i - 1))) (1 + 1) ((1 + 1 : ℕ) * t)},
      IsQuotientMap q ∧ ∀ x y, q x = q y ↔ ∃ γ ∈ ΓVℂ, poincareExt (γ : SL2C) x.1 = y.1 := by
  obtain ⟨h₀⟩ := word_braid_axis hΨ (n := 1) (w := ![true, false]) ⟨0, rfl⟩ ⟨1, rfl⟩ e
  obtain ⟨f, c, c', -⟩ := rl_isIso_vlGluing.exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨g, -⟩ := gluedTets_homeomorph DV DV_conditions
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets DV DV_conditions
  have hG : DV.pairGroup = ΓVℂ := by
    have e : Set.range DV.pairF = φC '' Set.range (fun x : Fin 4 × Fin 4 => pairQ x.1 x.2) := by
      rw [← Set.range_comp]; rfl
    rw [PlacedIdealGluing.pairGroup, e, ← MonoidHom.map_closure, (vl_pairs).1]
    rfl
  rw [hG] at orb
  let H := g.symm.trans ((Homeomorph.mk f c c').symm.trans h₀)
  refine ⟨H ∘ q, H.isQuotientMap.comp hq, fun x y => ?_⟩
  rw [← orb]
  exact H.injective.eq_iff

end QOU.Archimedean.KnotComplementVolume
