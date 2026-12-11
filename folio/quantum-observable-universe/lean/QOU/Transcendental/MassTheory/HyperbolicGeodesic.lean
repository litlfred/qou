import QOU.Transcendental.MassTheory.HyperbolicGeodesic.IsTotallyGeodesicInter

/-
# HyperbolicGeodesic.lean (C3) — the honest wall, and the conditional
# totally-geodesic classification.

With the metric `dH` and the two boundary isometries now DERIVED
(`HyperbolicMetric`, `HyperbolicIsometryReflection`,
`HyperbolicIsometryInversion`), this file states what remains genuinely open —
geodesic existence + uniqueness in `H³` — as a **content-bearing class**, and
proves, *conditional on it*, that the fixed set of
each boundary isometry is totally geodesic.  That is the vertical-plane /
hemisphere classification Thurston cites: here it is DERIVED from the isometries
plus the single named uniqueness hypothesis, not adopted.

## What is a minimizer here (`IsHypMinimizer`)

A constant-speed length-minimiser: an admissible path whose length equals `dH x
y` and whose hyperbolic speed `‖γ'‖/z` is constant along `[0,1]`.  Constant speed
pins the CANONICAL parametrisation — the geodesic one — so that uniqueness is the
*true* geodesic-uniqueness statement (unique up to nothing), not the false
"unique up to reparametrisation".  A length-minimiser can always be reparametrised
to constant speed without changing its length, so this is the standard geodesic
convention, not a restriction of content.

## The wall (`HypMinimizerUnique`) — since CLOSED

**Status update:** the class is now inhabited without assumption —
`hypMinimizerUnique_derived` (`QOU.Archimedean.HyperbolicGeodesicUniqueness`,
sorry-free) and the instance `instHypMinimizerUnique`
(`QOU.Archimedean.TotallyGeodesicUnconditional`). The paragraph below is the
original statement of the wall, kept as the record of what was proved.

`HypMinimizerUnique` axiomatises exactly ONE proposition: between two points of
`H³` a constant-speed minimiser is unique (pointwise).  This is the real Mathlib-
scale gap — Mathlib 4.24.0 has no hyperbolic Riemannian geometry, no geodesics,
no `exp`, no uniqueness theorem — and it is stated as an open `class` with a
content-bearing field and **no instance**.  It is a *primary* conjecture (its
signature binds no other conjecture class).  Per AGENTS.md this is honest
representation of an open problem, NOT laundering: the field states the genuine
uniqueness proposition, and no trivial instance is fabricated to "close" it.

  * **Existence** of such minimisers is *also* open (same wall).  The
    classification below is therefore conditional AND vacuous-safe: it says only
    that IF a minimiser between two face points exists, its segment stays in the
    face.  It fabricates no minimiser.

## What is DERIVED (sorry-free, modulo the class hypothesis)

`fixedSet_isTotallyGeodesic` — for any `dH`-isometry `φ` that is involutive, the
fixed set `{p | φ p = p}` is totally geodesic: given `x, y ∈ Fix(φ)` and a
minimiser `γ`, the image `φ ∘ γ` is again a minimiser between the same endpoints
(here `φ` fixes them), so by uniqueness `γ t = (φ∘γ) t = φ(γ t)`, i.e. `γ t ∈
Fix(φ)`.  Instantiated at the vertical reflection and at a boundary inversion,
this gives the two Thurston families:

  * `verticalPlaneFix_isTotallyGeodesic` — the vertical plane `Fix(reflection)`;
  * `hemisphereFix_isTotallyGeodesic` — the hemisphere `Fix(inversion c R)`.

Only the `[HypMinimizerUnique]` hypothesis is used; `#print axioms` on these
shows it and no `sorryAx`.

## Drain accounting (what this whole T2 tranche changes)

DERIVED now: the metric `dH` (an inf of path lengths, not an adopted `ds²`), and
both isometries.  CITED/OPEN now: **only** minimizer existence + uniqueness (the
`HypMinimizerUnique` conjecture).  The unused exhaustiveness half of the old
`GeodesicFaceH3` citation ("these are the ONLY totally-geodesic surfaces") is not
part of the obligation and is dropped.

Archimedean (ℝ): `‖·‖`, ordering — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.3 p. 12 (geodesics), §2.1 p. 10 (two-planes)
  -- Ref: [ratcliffe] §4.6–4.7 (geodesics and totally-geodesic surfaces of `H³`)
  -- Ref: [benedetti-petronio] §A ; [milnor1982] Appendix
  -- Ref: [leitner2026] beans qou-473l (T2 C3), qou-idvt (T2), qou-r111 (the
  --   geodesic-uniqueness wall)

The earlier steps of this file are a chain of modules under `HyperbolicGeodesic/`, one
archimedean step each (issue #12834).

Archimedean step: T3 verticalPlane_inter_hemisphere_isTotallyGeodesic
-/

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **Geodesic arc locus from intersecting a vertical plane and a hemisphere (`qou-r111`):**
Conditional on `HypMinimizerUnique`, the intersection `verticalPlaneFix ∩ hemisphereFix c R`
is totally geodesic in `H³`. -/
theorem verticalPlane_inter_hemisphere_isTotallyGeodesic [HypMinimizerUnique]
    {c : E} (hc : c 2 = 0) {R : ℝ} (hR : 0 < R) :
    IsTotallyGeodesic (verticalPlaneFix ∩ hemisphereFix c R) :=
  isTotallyGeodesic_inter verticalPlaneFix_isTotallyGeodesic
    (hemisphereFix_isTotallyGeodesic hc hR)

end QOU.Archimedean
