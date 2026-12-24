import QOU.Transcendental.MassTheory.KnotComplementVolume.QuotientVolumeFiveTwo

/-!
# `Vol(4₁)` and `Vol(5₂)` as volumes of `H³/Γ`, conditional on a named fundamental domain

`QOU.Transcendental.MassTheory.HyperbolicManifoldVolume` defines the volume of `H³/Γ`
for a countable `Γ ≤ SL(2, ℂ)` (`quotientVolume`) and proves that a fundamental domain
made of placed ideal tetrahedra gives `Σ Λ-sums = Σ D(zᵢ)`. This file applies it to the
two knots whose volumes the corpus carries as closed forms:

    VOL_4_1 = 2 Cl₂(π/3) = 2 · 3Λ(π/3)            (FigureEightVolume)
    VOL_5_2 = 3 D(y₁),  y₁³ − 2y₁² + 3y₁ − 1 = 0     (FiveTwoVolumeConstant)

## The groups

Riley's parabolic representations (`QOU.Core.RileyParabolicRepresentation`):

* `figureEightKnotGroup` — the presented group `⟨x, y | W x W⁻¹ y⁻¹⟩`, `W = x⁻¹ y x y⁻¹`
  (the two-bridge presentation of `π₁(S³ ∖ 4₁)`), and `rileyHolonomy₄₁` — its
  homomorphism to `SL(2, ℂ)`, `x ↦ [[1, 1], [0, 1]]`, `y ↦ [[1, 0], [−ω, 1]]`,
  `ω = e^{2πi/3}`. That this is a homomorphism is PROVED (`figureEight_relation` at
  `ω² + ω + 1 = 0`, `QOU.Core.RileyKnotGroups.rileyHolonomy₄₁Of`). `rileyGroup₄₁` is its image; its entries lie in `ℤ[ω]`.
* `rileyGroup₅₂ u` — likewise for `5₂`, `W = x y x⁻¹ y⁻¹ x y`, at a root `u` of
  `u³ − u² + 2u − 1` (`fiveTwo_relation`).

## The named hypotheses (no instance is provided; providing one would be a defect)

* `FigureEightFundamentalDomain` — the two regular ideal tetrahedra
  `T₁ = (∞, −ω, 0, 1)`, `T₂ = (∞, −1, 0, ω)` (placed concretely below as images of
  Milnor's normalized chimney; proved disjoint, `figureEightT₁_disjoint_T₂`) form a
  fundamental domain for `rileyGroup₄₁`. Proved toward it, in `QOU.Core.RileyParabolicRepresentation`: the four
  face pairings on ideal vertices and the two edge cycles of length six with identity
  cycle transformation — the combinatorial hypotheses of Poincaré's polyhedron theorem.
  What stays named: Poincaré's theorem itself (with its completeness and side
  conditions), i.e. that these data yield a fundamental domain.
* `FiveTwoFundamentalDomain u` — three placed ideal tetrahedra of shape `y₁` form a
  fundamental domain for `rileyGroup₅₂ u`. Nothing toward it is proved here.

Neither hypothesis mentions a volume: each is a statement about a group and a region of
`H³`, true by Thurston (`4₁`: Thurston notes Ch. 4; `5₂`: the canonical triangulation),
and falsifiable in principle. Riley's theorem that `π₁(S³ ∖ K) → Γ` is injective, and
Mostow rigidity (that the number is an invariant of the knot), are cited, not
formalized; they are what licenses calling `quotientVolume rileyGroup₄₁` "Vol(4₁)".

## What is proved

* `quotientVolume_figureEight` — under `FigureEightFundamentalDomain`,
  `quotientVolume rileyGroup₄₁ = VOL_4_1 = 2 Cl₂(π/3)`.
* `quotientVolume_fiveTwo` — under `FiveTwoFundamentalDomain u`,
  `quotientVolume (rileyGroup₅₂ u) = VOL_5_2 = 3 D(y₁)`.
* `fiveTwoTriangulation_quotientVolume` — under the same hypothesis, the corpus's
  `FiveTwoTriangulation y₁ vol` holds with `vol` the volume of `H³/rileyGroup₅₂ u`: the
  free real `vol` of bean `qou-b84o` gets a referent, and its field `vol_eq_three_D`
  becomes a consequence of a hypothesis that does not mention volume.
* `fiveTwoShape_acute` — the three dihedral angles of `y₁` are acute (from Vieta:
  `Re y₁ = 1 − t/2 ∈ (1/2, 1)` and `|y₁|² = 1/t > 1` for the real root `t ∈ (0, 1)`), which
  is what Milnor's chimney formula needs.

Archimedean (ℝ, ℂ): `√3`, `Λ`, the hyperbolic measure — §7c, §7e. Riley's generators,
the relations in `SL(2, R)`, the presented knot groups and the holonomies (at any root of
the Riley polynomial in any commutative ring `R`) are algebra, in
`QOU.Core.RileyKnotGroups`. The archimedean steps are a chain of modules under
`KnotComplementVolume/`, one each.

Archimedean step: T3 fiveTwoTriangulation_quotientVolume

No `sorry`, no axiom, no empirical input.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-- Ref: [thurston1978] Ch. 4 (the figure-eight complement), Ch. 6–7 (volume)
-- Ref: [ratcliffe] §11.2 (Poincaré's polyhedron theorem)
-- Ref: [milnor1982] (the volume of an ideal tetrahedron)
-- Ref: [neumann-zagier1985] (volumes of hyperbolic 3-manifolds; `Σ D(zᵢ)`)
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

open QOU.Knot.FiveTwoVolume in
/-- **`FiveTwoTriangulation` with `vol` given a referent.** Under the named fundamental
domain hypothesis, the corpus's class `FiveTwoTriangulation y₁ vol` holds with `vol` the
hyperbolic volume of `H³/rileyGroup₅₂` — no longer a free real. -/
theorem fiveTwoTriangulation_quotientVolume {u : ℂ} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0)
    [FiveTwoFundamentalDomain hu] :
    FiveTwoTriangulation fiveTwoShape (quotientVolume (rileyGroup₅₂ hu)).toReal where
  shape_im_pos := fiveTwoShape_im_pos
  shape_root := by
    have := fiveTwoShape_cubic
    simp only [fiveTwoSaddleCubic]
    linear_combination this
  vol_eq_three_D := by
    rw [quotientVolume_fiveTwo hu, ENNReal.toReal_ofReal]
    · rfl
    · exact mul_nonneg (by norm_num)
        (QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg fiveTwoShape_im_pos)

end QOU.Archimedean.KnotComplementVolume
