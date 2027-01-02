import QOU.Core.LayeredGluing.RRLLWord
import QOU.Transcendental.LayeredGluing.FoldedComplement
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph
import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterPoincare
import QOU.Transcendental.SimplexGluing.Relabel
import QOU.Transcendental.SimplexGluing.TwoThreeMove

/-!
# `ℍ³ / Γ_V` is the complement of the 2-bridge link `10/3`

**Theorem (`gammaV_complement`).** There is a homeomorphism `s` from the 2-bridge space with the slopes `(1, -1)` and `(3, 7)` to the
3-sphere, and a quotient map from `ℍ³` onto the complement of the link, whose fibres are exactly the orbits of `ΓVℂ`. Since
`(3, 7) = 3 (1, -1) + 10 (0, 1)`, the link is the 2-bridge link `10/3`.

**Why.** The six layered tetrahedra of the word `RRLL` are the complement of this link (`folded_complement`, `bridgeSlope_rrll`). Two
3–2 moves take them to four tetrahedra (`tvSix_isMove`, `tvFive'_isMove`), and these four are the gluing `vlGluing` (`tvFour_isIso_vlGluing`).
Renamings and moves do not change the space (`Glue.IsIso.exists_homeomorph`, `Glue.IsMove.exists_homeomorph`). Placed as the regular
ideal tetrahedra `DV`, the four tile `ℍ³` by Poincaré's theorem, and the face pairings generate `ΓVℂ` (`exists_quotientMap_gluedTets`,
`gluedTets_homeomorph`, `vl_pairs`).

That `10/3` is the closure of the braid `σ₁σ₂⁻¹` together with its axis, the link `6²₂`, is a classical isotopy and is cited.

Archimedean step: T3 `gammaV_complement`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-- Ref: [ratcliffe] §11.2 (Poincaré's theorem).
-/

set_option autoImplicit false

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyMappingTorusLetterGluing QOU.Core.LayeredGluing QOU.Core.SimplexGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.IdealPoincareGlobalStep Topology
open QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **`ℍ³ / Γ_V` is the complement of the 2-bridge link `10/3` in the 3-sphere.** -/
theorem gammaV_complement :
    ∃ s : Bridge ℝ 1 (-1) 3 7 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      ∃ q : ↥(upperHalf : Set (Fin 3 → ℝ)) → {x // ¬∃ y : Bridge ℝ 1 (-1) 3 7, y.IsLink ∧ s y = x}, IsQuotientMap q ∧
        ∀ x y, q x = q y ↔ ∃ γ ∈ ΓVℂ, poincareExt (γ : SL2C) x.1 = y.1 := by
  have key := folded_complement (w := rrll) ⟨0, rfl⟩ ⟨2, rfl⟩
  rw [bridgeSlope_rrll] at key
  obtain ⟨s, ⟨h₀⟩, -⟩ := key
  obtain ⟨f₁, c₁, c₁', -⟩ := rrll_isIso_tvSix.exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₂, c₂, c₂', -⟩ := (Glue.isIso_ofSplit (m := 3) (k := 3) tvSix).exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₃, c₃, c₃', -⟩ := tvSix_isMove.exists_homeomorph (θ := 2 / 3) (by norm_num)
  obtain ⟨f₄, c₄, c₄', -⟩ := (Glue.isIso_ofSplit (m := 3) (k := 2) tvFive).exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₅, c₅, c₅', -⟩ := tvFive_isIso.exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₆, c₆, c₆', -⟩ := (Glue.isIso_ofSplit (m := 2) (k := 3) tvFive').exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₇, c₇, c₇', -⟩ := tvFive'_isMove.exists_homeomorph (θ := 2 / 3) (by norm_num)
  obtain ⟨f₈, c₈, c₈', -⟩ := (Glue.isIso_ofSplit (m := 2) (k := 2) tvFour).exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨f₉, c₉, c₉', -⟩ := tvFour_isIso_vlGluing.exists_homeomorph (R := ℝ) (c := 2)
  obtain ⟨g, -⟩ := gluedTets_homeomorph DV DV_conditions
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets DV DV_conditions
  have hG : DV.pairGroup = ΓVℂ := by
    have e : Set.range DV.pairF = φC '' Set.range (fun x : Fin 4 × Fin 4 => pairQ x.1 x.2) := by
      rw [← Set.range_comp]; rfl
    rw [PlacedIdealGluing.pairGroup, e, ← MonoidHom.map_closure, (vl_pairs).1]
    rfl
  rw [hG] at orb
  let k : Glue.Space (Glue.ofGluing (folded rrll)) ℝ 2 ≃ₜ Glue.Space (Glue.ofGluing vlGluing) ℝ 2 :=
    (Homeomorph.mk f₁ c₁ c₁').trans ((Homeomorph.mk f₂ c₂ c₂').symm.trans ((Homeomorph.mk f₃ c₃ c₃').trans
      ((Homeomorph.mk f₄ c₄ c₄').trans ((Homeomorph.mk f₅ c₅ c₅').trans ((Homeomorph.mk f₆ c₆ c₆').symm.trans
        ((Homeomorph.mk f₇ c₇ c₇').trans ((Homeomorph.mk f₈ c₈ c₈').trans (Homeomorph.mk f₉ c₉ c₉'))))))))
  let H : GluedTets DV ≃ₜ {x // ¬∃ y : Bridge ℝ 1 (-1) 3 7, y.IsLink ∧ s y = x} := g.symm.trans (k.symm.trans h₀)
  refine ⟨s, H ∘ q, H.isQuotientMap.comp hq, fun x y => ?_⟩
  rw [← orb]
  exact H.injective.eq_iff
end QOU.Archimedean.KnotComplementVolume
