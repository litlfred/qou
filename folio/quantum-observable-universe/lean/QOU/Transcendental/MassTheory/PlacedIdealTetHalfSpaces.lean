/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.GeodesicHermitianMobius
import QOU.Core.IdealTetHermitianFaces
import QOU.Transcendental.MassTheory.IdealTetEqChimney
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.MeasurableSetPlacedIdealTet

/-!
# The placed ideal tetrahedron is cut out by four geodesic half-spaces

The pieces of an ideal Poincaré polyhedron are the placed chimneys
`placedIdealTet g t α β γ = g · chimney (inscribedTriangle 1 t α β γ) 1`. This file shows
that each is the intersection of four open half-spaces `F_H > 0` of geodesic-plane forms
(`QOU.Core.GeodesicHermitianForm`), one for each face:

`placedIdealTet_eq_halfSpaces`: the placed chimney is `halfSpaces` of the four face forms
`tetForms` (`QOU.Core.IdealTetHermitianFaces`) pulled back by `g⁻¹`. Its one archimedean
input is that the floor `√(1 − x² − y²) < t` is `t > 0` and `N(w) > 1`; the rest
(`halfSpaces_tetForms`, `image_halfSpaces`) is ring algebra in Core.

The last step is `image_halfSpaces`, the Möbius law for half-spaces, so the face of a placed
tetrahedron is the image of a face of the standard one and lies on the plane `F_{g⁻¹*Hg⁻¹} = 0`.
This is the set-up of the face step of Poincaré's polyhedron theorem (milestone P1 of
`docs/audits/2026-12-14-hyperbolic-3-space-library-plan.md`).

Archimedean (ℝ): `Real.sqrt` and the circle points `(cos a, sin a)` of the chimney — §7c.

Archimedean step: T3 placedIdealTet_eq_halfSpaces

-- Ref: [ratcliffe] §4.4, §6.5 ; [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.PlacedIdealTetHalfSpaces

open Set
open QOU.Core.QuaternionPoincare QOU.Core.UnitSphereInversion
open QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces
open QOU.Archimedean QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **The placed chimney is the intersection of four geodesic half-spaces**: the faces of
the standard tetrahedron pulled back by `g⁻¹`. -/
theorem placedIdealTet_eq_halfSpaces (g : SL2C) {t α β γ : ℝ}
    (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ) (hsum : α + β + γ = Real.pi) :
    placedIdealTet g t α β γ =
      halfSpaces (fun k => pullSL (tetForms (circlePoint 1 t) (circlePoint 1 (t + 2 * γ))
        (circlePoint 1 (t + 2 * γ + 2 * α)) k) g⁻¹) := by
  have hT : ∀ P₁ P₂ P₃ : ℝ × ℝ, idealTetrahedron P₁ P₂ P₃ = halfSpaces (tetForms P₁ P₂ P₃) := by
    intro P₁ P₂ P₃
    rw [halfSpaces_tetForms]
    ext p
    rw [mem_idealTetrahedron, hemisphereExterior, mem_setOf_eq, mem_setOf_eq, upperHalf,
      mem_setOf_eq, nsq]
    refine and_congr ?_ Iff.rfl
    constructor
    · intro h
      have hz : 0 < p 2 := lt_of_le_of_lt (Real.sqrt_nonneg _) h
      have := (Real.sqrt_lt' hz).mp h
      exact ⟨hz, by nlinarith⟩
    · rintro ⟨hz, h⟩
      exact (Real.sqrt_lt' hz).mpr (by nlinarith)
  rw [placedIdealTet, ← idealTet_eq_chimney hα hβ hγ hsum, hT,
    image_halfSpaces g _ (horiz_tetForms_β _ _ _)]

end QOU.Archimedean.PlacedIdealTetHalfSpaces
