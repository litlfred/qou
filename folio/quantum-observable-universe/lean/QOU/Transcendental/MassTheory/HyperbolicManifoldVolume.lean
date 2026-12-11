import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.IsFundamentalDomainSlab

/-!
# The hyperbolic volume of `H³/Γ`

Bean `qou-b84o` parked `Vol(5₂)` because Lean had no **definition** of the hyperbolic
volume of a 3-manifold, only of a triangulation (`IdealTriangulation.volume = Σ D(zᵢ)`).
This file gives one, for every manifold of the form `H³/Γ` with `Γ` a countable subgroup
of `SL(2, ℂ)` — which, by the uniformization of complete hyperbolic 3-manifolds, is every
orientable one (Thurston; Ratcliffe §8), cusped knot complements included.

**The definition.** `SL(2, ℂ)` acts on `Fin 3 → ℝ` by the Poincaré extension on `H³` and
by the identity off it (`mobiusAction`; the action of
`QOU.Transcendental.MassTheory.HyperbolicMobiusAction`). For a countable `Γ ≤ SL(2, ℂ)`,

    quotientVolume Γ  :=  MeasureTheory.covolume Γ (Fin 3 → ℝ) hypVolume,

Mathlib's covolume: the `hypVolume` of a fundamental domain for `Γ`, `0` if `Γ` has none.

* `smulInvariantMeasure` — `Γ` preserves `hypVolume`. Discharged by
  `hypVolume_poincareExt_image` (the whole of `SL(2, ℂ)` preserves it), not assumed.
* `hypVolume_eq_of_isFundamentalDomain` — **any two fundamental domains have the same
  volume** (`IsFundamentalDomain.measure_eq`), so the definition does not depend on a
  choice; `quotientVolume_eq` — the covolume IS that common value.
* `quotientVolume_eq_sum` — if the fundamental domain is a finite union of pieces that
  overlap only in null sets, the volume is the sum of the pieces' volumes.
* `hypVolume_placedIdealTet`, `quotientVolume_eq_sum_lob`, `quotientVolume_eq_sum_D` —
  **the bridge to the triangulation volume**: an ideal tetrahedron placed in `H³` by an
  element of `SL(2, ℂ)` (the image of Milnor's normalized chimney) has volume
  `Λ(α) + Λ(β) + Λ(γ)` (Milnor, `OrthoschemeTiling.hypVolume_chimney_inscribedTriangle`),
  equal to `D(z)` for an acute shape `z` (`IdealTetVolumeChimneyBridge`). So a fundamental
  domain made of placed ideal tetrahedra gives `Vol(H³/Γ) = Σ Λ-sums = Σ D(zᵢ)`.
* `isFundamentalDomain_slab`, `quotientVolume_parabolicGroup` — **non-vacuity**: the rank-1
  parabolic group `{T(n) : n ∈ ℤ}` has the unit slab as a fundamental domain, so the
  hypotheses of the theorems above are satisfiable.

**What is NOT here.** That a given knot complement is `H³/Γ` for a given `Γ` (Riley,
Thurston), Mostow rigidity (that the number depends on the manifold only), and the
statement that a specific union of tetrahedra is a fundamental domain (Poincaré's
polyhedron theorem). The knot-specific statements, conditional on the last of these as a
named hypothesis, are in `QOU.Transcendental.MassTheory.KnotComplementVolume`.

Archimedean (ℝ, ℂ): Lebesgue measure, fundamental domains, `Λ` — §7c, §7e. The action
of `SL(2, ℂ)` (`mobiusAction`), `g • A ∩ H³ = g '' (A ∩ H³)` and the parabolic group
`{T(n)}` are algebra, in `QOU.Core.QuaternionPoincareExtension`. The measure steps are a
chain of modules under `HyperbolicManifoldVolume/`, one archimedean step each.

Archimedean step: T3 quotientVolume_parabolicGroup

No `sorry`, no axiom, no empirical input.

-- Ref: [ratcliffe] §6.6 (fundamental domains), §8.1 (`H³/Γ`), §11.2 (Poincaré's theorem)
-- Ref: [thurston1978] Ch. 6–7 (volume of hyperbolic 3-manifolds; ideal triangulations)
-- Ref: [milnor1982] (the volume of an ideal tetrahedron)
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **Non-vacuity.** The quotient volume of `H³/{T(n)}` is computed by the slab: the
definition applies to an exhibited group with an exhibited fundamental domain. -/
theorem quotientVolume_parabolicGroup :
    quotientVolume parabolicGroup = hypVolume QOU.Archimedean.HyperbolicQuotient.slab :=
  quotientVolume_eq parabolicGroup isFundamentalDomain_slab

end QOU.Archimedean.HyperbolicManifoldVolume
