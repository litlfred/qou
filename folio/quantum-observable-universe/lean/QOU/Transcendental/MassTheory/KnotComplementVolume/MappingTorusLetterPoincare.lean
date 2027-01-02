import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterConditions
import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterVolume
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolumeProved

/-!
# `Vol(M_V) = 2 · Vol(4₁)`, unconditional

`quotientVolume_ΓVℂ` assumed two named fundamental domains. The one for Riley's group is
`figureEightFundamentalDomain_of_poincare`. The one for `ΓVℂ` is supplied here by the same
theorem: the four placed regular ideal tetrahedra `DV` satisfy Poincaré's hypotheses
(`DV_conditions`), and their face pairings generate exactly `ΓVℂ` (`vl_pairs`, carried by `φC`).
With the instance `idealPoincarePolyhedron` both hypotheses are discharged.

**Theorem (`quotientVolume_ΓVℂ_proved`).** `Vol(ℍ³ / ΓVℂ) = 2 · VOL_4_1`, with no hypothesis.

Archimedean step: T3 quotientVolume_ΓVℂ_proved

-- Ref: [ratcliffe] §11.2 (Poincaré's theorem); [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyMappingTorusLetterGluing
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.IdealPoincare
open QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.IdealPoincareGlobalStep

/-- **`MappingTorusLetterFundamentalDomain` follows from Poincaré's theorem**: `DV` tiles, and its
pairing group is `ΓVℂ`. -/
instance mappingTorusLetterFundamentalDomain_of_poincare [hP : IdealPoincarePolyhedron] :
    MappingTorusLetterFundamentalDomain where
  exists_fd := by
    have h := (hP.tiles DV DV_conditions).2
    have hG : DV.pairGroup = ΓVℂ := by
      have e : Set.range DV.pairF = φC '' Set.range (fun x : Fin 4 × Fin 4 => pairQ x.1 x.2) := by
        rw [← Set.range_comp]; rfl
      rw [PlacedIdealGluing.pairGroup, e, ← MonoidHom.map_closure, (vl_pairs).1]
      rfl
    rw [hG] at h
    exact ⟨_, h⟩

/-- **`Vol(M_V) = 2 · Vol(4₁)` with no hypothesis.** -/
theorem quotientVolume_ΓVℂ_proved :
    quotientVolume ΓVℂ = 2 * ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_ΓVℂ

end QOU.Archimedean.KnotComplementVolume
