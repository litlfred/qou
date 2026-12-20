/-
  H1: the hyperbolic volume measure on upper half-space `H³`.

  THE GAP THIS STARTS FILLING.  Mathlib has NO hyperbolic geometry.  Measured
  over the restored olean tree (6990 modules, `lake-cache/qou-v4-24-0`):

      modules matching *hyperbol*            0
      modules matching *clausen* / *lobachev* 0

  The one near hit is the **2-dimensional modular-forms** upper half plane
  `UpperHalfPlane`.  It carries the hyperbolic **metric**
  (`Mathlib/Analysis/Complex/UpperHalfPlane/Metric.lean`: `Dist ℍ`, `dist_eq`,
  `isometry_real_vadd` / `isometry_pos_mul`, and `ModularGroup.S` acting by
  isometries) and a `ChartedSpace ℂ` / `IsManifold` structure, but **no volume
  measure and no geodesics**, and it is in dimension **two**.  That dimension is
  what makes it not a route to `H³`.  (Corrected 2026-11-22, bean `qou-6eik`: this
  paragraph used to say ℍ carries "no Riemannian metric", which is false.)  So `qou-idvt` T2 ("the ideal tetrahedron's volume IS the Λ-sum")
  cannot even be STATED against current Mathlib.  Bean `qou-5gai` tiers the fill
  H1-H5; this file is H1, the measure itself.

  WHAT IS HERE.  The upper half-space and the measure `dx dy dz / z³`, with the
  facts that make it a legitimate object to integrate against: the density is
  measurable, strictly positive exactly on `H³`, and the measure is supported
  there (the complement is null).  That last one is the non-vacuity check --
  a measure that turned out to be zero, or to charge the boundary, would make
  every later statement meaningless.

  THE CARRIER IS `Fin 3 → ℝ`, AND THE CHOICE IS LOAD-BEARING.  An earlier
  revision of this file used `ℝ × ℝ × ℝ`; that was migrated here because the
  Prod carrier cannot support H2 at all.  Measured 2026-08-08, each row an
  `infer_instance` run against the restored cache:

      volume on `ℝ × ℝ × ℝ`  : `IsAddHaarMeasure` FAILS to synthesize, as does
                               `IsAddRightInvariant`; `Measure.Haar.Prod` does
                               not exist.  Fubini (`lintegral_prod`) does work.
      volume on `Fin 3 → ℝ`  : `IsAddHaarMeasure`, `IsAddRightInvariant`,
                               `finrank = 3`, `addHaar_smul` ALL available; and
                               Fubini still works, via
                               `measurePreserving_piFinSuccAbove`, which splits
                               one coordinate off measure-preservingly.

  So Pi has BOTH and Prod has only Fubini.  H2's dilation invariance needs
  `addHaar_smul` (Lebesgue's `λ³` against the density's `1/λ³`), so on Prod it
  was not merely awkward but unavailable.  **Do not "simplify" this back to
  `ℝ × ℝ × ℝ`** -- that is the trap this migration exists to close.  Tracked in
  bean `qou-5gai`.

  WHAT IS *NOT* HERE -- read before citing.

  * **H2 is PARTLY done.**  Proved: **dilation** (`hypVolume_smul`) -- `λ³` from
    Lebesgue against `1/λ³` from the density, cancelling exactly, the exponent
    forced by `finrank ℝ (Fin 3 → ℝ) = 3` rather than chosen -- and **horizontal
    translation** (`hypVolume_add_left`), where the `v 2 = 0` hypothesis is
    essential rather than technical, since a *vertical* translation genuinely
    is not an isometry.  Together these are the boundary's similarity group.
    **Update (2026-11-20, bean `qou-h2mb`):** inversion in the unit sphere and
    height-fixing linear maps with `|det| = 1` (vertical-axis rotations) are now
    proved in `QOU.Archimedean.HyperbolicVolumeInversion`
    (`hypVolume_inversion_image`, `hypVolume_linear_image`).  The paragraph
    below is the state before that file.
    **Still missing (before 2026-11-20):** the rest of the isometry group of `H³`, i.e. the Möbius
    action of `PSL₂(ℂ)` -- in particular inversion, which is the generator that
    makes the group act transitively and is not reachable from these two.  So
    the measure is **not** yet known invariant under all hyperbolic isometries.
    **No metric, no geodesics, no isometry group** is defined here at all.

    **Cross-ref (T2 metric backfill).**  A genuine metric now DOES exist:
    `QOU.Archimedean.HyperbolicMetric.dH` derives the hyperbolic *distance* as an
    infimum of path lengths, and `HyperbolicIsometryInversion.dH_boundaryInversion`
    proves the boundary INVERSION is a `dH`-isometry (the transitive generator).
    This does NOT transfer to `hypVolume` for free -- the volume's invariance under
    inversion is a separate change-of-variables computation on this measure, still
    to be done -- but the isometry itself is no longer missing, only its action on
    THIS measure.  (`dH`, the two isometries, and geodesics live in the
    `EuclideanSpace ℝ (Fin 3)` carrier, which -- unlike this `Fin 3 → ℝ` -- carries
    the inner product the metric needs.)
  * **No ideal tetrahedron** (H3), and **no `Vol = Λ-sum`** (H4 = `qou-idvt`
    T2).  In particular this file does NOT connect to
    `IdealTetrahedronVolumeConcavity.volChart`, which remains DEFINED as the
    Λ-sum and analytic in content.
  * **`qou-7y3g` and `qou-krvm` (iv) are untouched.**
  * **Nothing wired.**  No mass, binding, or substrate claim.

  ROUTE CHECKED AND REJECTED -- the tetraplectic structure.  The corpus's
  `def:bring-cone-tetraplectic-structure` / `EkParitySplit` /
  `TetraplecticProductRecurrence` do
  carry a "volume form", so it is worth saying why it is not a shortcut here:
  the tetraplectic `Ω` is a **4-form on the real-4-dimensional Bring cone**
  `C(𝓑) ⊂ ℂ⁵`, built by averaging over `S₅` to make `L²(M, Ω)` decompose into
  `S₅`-irreps, and the corpus's formal tetraplectic content is the **c₃ Faddeev
  q-series reduction** (`e_k(q,q³,…) = q^{k²}/(q²;q²)_k`).  Different manifold,
  different dimension, different geometry -- it is not the Riemannian volume of
  an ideal simplex in `H³` and supplies no part of H4.  (`Vol(4₁)` does appear
  in the tetraplectic orbit via the c₃ carrier `S = c₃ + Vol(4₁)`, but per
  AGENTS.md §"Defined residual ≠ derived decomposition" that residual is a
  DEFINITION and the `−Vol(4₁)` identification is not derived, so it is not a
  route to hyperbolic volume either.)  Recorded so the next agent does not
  re-walk it.

  Archimedean (ℝ): Lebesgue measure, ordering -- §7c.

  -- Ref: [thurston1978] Ch. 1 (the upper half-space model)
  -- Ref: [leitner2026] beans qou-5gai (H1), qou-idvt (T2), qou-7y3g

Archimedean step: T3 `isOpen_upperHalfSpace`. The remaining 13 statement(s) of this file are one per module in the `HyperbolicVolumeMeasure/` chain; import `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.IntegralIoiHemisphereStrictMono` for all of them.

-/

import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set

open scoped Pointwise


/-- **Upper half-space**, the domain of the `H³` model: points of `ℝ³` with
positive last coordinate. -/
def upperHalfSpace : Set (Fin 3 → ℝ) := {p | 0 < p 2}

theorem isOpen_upperHalfSpace : IsOpen upperHalfSpace :=
  isOpen_lt continuous_const (continuous_apply 2)

theorem measurableSet_upperHalfSpace : MeasurableSet upperHalfSpace :=
  isOpen_upperHalfSpace.measurableSet


/-- The hyperbolic density `1/z³`.  Outside the upper half-space `z ≤ 0`, where
`ENNReal.ofReal` sends the (non-positive) value to `0` -- so the measure below
is automatically supported on `H³` rather than needing a cutoff. -/
noncomputable def hypDensity (p : Fin 3 → ℝ) : ENNReal :=
  ENNReal.ofReal (1 / p 2 ^ 3)


end QOU.Archimedean.HyperbolicVolume
