/-
  Groups acting on H³, and the volume of a quotient — DERIVED, not entered.

  Bean `qou-hq3m`, child of `qou-8mtd`.

  ═══ WHAT WAS ACTUALLY MISSING ═══

  `qou-8mtd` says the volume of a topological 3-manifold is undefined, and adds that
  Mathlib has no hyperbolic 3-manifolds.  The second half is true of Mathlib and
  **misleading about this corpus**, which already has a great deal:
  `HyperbolicVolumeMeasure` builds `hypVolume = dx dy dz / z³` on `upperHalfSpace`
  sorry-free, `TotallyGeodesicFaces` proves vertical planes and hemispheres totally
  geodesic, and `IdealTriangulation` proves the shape-parameter triple.

  What was missing is one specific thing: **a group acting.**  There was a measure on
  H³ and there were individual isometries, but no group, no discrete subgroup, and no
  quotient — which is the whole distance between "we have H³" and "we have a
  hyperbolic 3-manifold":

      H³  --(Γ acts: by isometries, freely, discretely)-->  H³/Γ

  That absence is *why* `Encounter.MostowRigidity.volume` has to be an entered decimal
  literal and `MathlibExt.HyperbolicVolumeBridge.vol` an assumed class field.  Neither
  had anything to attach to.

  ═══ WHAT IS PROVED HERE ═══

  For a group `Γ` of horizontal translations:

  1. `vaddInvariantMeasure` — **Γ preserves hyperbolic volume.**  This is the content.
     It is not assumed: it is discharged by the corpus's own `hypVolume_add_left`,
     whose `v 2 = 0` hypothesis is exactly membership in `horizontal`.
  2. `vadd_mem_upperHalfSpace` — Γ acts on H³ itself, not merely on ℝ³.  A translation
     with a vertical component would fail this, and would not be an isometry.
  3. `vadd_right_injective` / `free_of_ne_zero` — the action is **free**.  This is what
     makes the quotient a manifold rather than an orbifold.
  4. `hypVolume_eq_of_isAddFundamentalDomain` — **the volume of the quotient is
     well-defined**: any two fundamental domains carry the same hyperbolic volume.

  Point 4 is a one-line application of Mathlib's `IsAddFundamentalDomain.measure_eq`,
  and on its own it would be a projection.  What makes it a *result* is that its
  `VAddInvariantMeasure` hypothesis is discharged by point 1 rather than assumed — so
  the volume of this quotient is derived from `hypDensity = 1/z³` and nothing else.
  For the first time in this corpus a manifold's volume has a referent instead of a
  literal.

  ═══ WHAT IS NOT PROVED, AND IS NOT NEARBY ═══

  **Mostow rigidity and Thurston hyperbolisation are untouched**, and nothing here is
  a step toward either.  A horizontal-translation quotient is a genuine hyperbolic
  3-manifold but a very special one.  It is **not** a knot complement, and nothing here
  makes `Vol(4₁)` the volume of a manifold: the exact `VOL_4_1 = 2·Cl₂(π/3)` that
  `figureEight` carries (since 2026-08-30; bean `qou-f8lit`) stays an entered value
  on the manifold side.

  Two limits stated precisely, because the loose version of each would overclaim:

  * **The exhibited lattice is rank 1, and `H³/ℤ` is NOT a cusp.**  A cusp
    cross-section is a torus and needs a **rank-2** lattice.  §5 proves the general
    horizontality lemma, so a rank-2 group satisfies every hypothesis of §1–§4; what
    §6 exhibits is a fundamental domain for the rank-1 case only.
  * **The volume is not computed, and is not claimed finite or nonzero.**  §4 and §6
    establish that the quotient volume is WELL DEFINED — every fundamental domain gives
    the same element of `ℝ≥0∞` — which is a different and weaker statement than knowing
    which element.  `∫ dz/z³` diverges at `z → 0`, so the slab's volume is *expected* to
    be `⊤`; that is **not proved here**, and is left open in `qou-hq3m`.

  The general bridge therefore stays exactly as conditional as it was.  What changes is
  that "the volume of a hyperbolic 3-manifold" is now a *definable* notion in at least
  one honest case, so the bridge's `vol` field is no longer the only way the corpus can
  say those words.

  ═══ ARCHIMEDEAN STEP ═══

  Archimedean step: T3 hypVolume_eq_of_isAddFundamentalDomain

  The group-theoretic half (the horizontal subgroup, freeness, the rank-1 lattice,
  countability) holds over any commutative ring and lives in
  `QOU.Core.HorizontalTranslationGroup`; it is re-exported here under the old names.
  What stays is measure theory: invariance of `hypVolume` and the fundamental domain.

  -- Ref: [thurston1978] Ch. 4 (quotients of H³ by discrete groups)
  -- Ref: [ratcliffe] §8 (fundamental domains and the volume of a quotient)
-/
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import QOU.Core.HorizontalTranslationGroup
import Mathlib.MeasureTheory.Group.FundamentalDomain

namespace QOU.Archimedean.HyperbolicQuotient

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-! ## §1 — The horizontal translation group (algebraic, `QOU.Core`)

A translation of `ℝ³` is an isometry of `H³` exactly when it leaves the height
coordinate alone. The subgroup `horizontal`, the class `IsHorizontal`, and the
translation lemmas hold over any commutative ring; they live in
`QOU.Core.HorizontalTranslationGroup` and are re-exported here at `R = ℝ`. -/

export QOU.Core.HorizontalTranslationGroup (horizontal mem_horizontal IsHorizontal
  height_eq_zero vadd_def vadd_height vadd_right_injective eq_zero_of_vadd_eq
  vadd_ne_of_ne_zero e₀ e₀_height e₀_ne_zero e₀_mem_horizontal isHorizontal_closure
  isHorizontal_zmultiples latticeE₀ e₀_mem_latticeE₀ latticeE₀_ne_bot zsmul_e₀_apply_zero
  exists_zsmul_of_mem_latticeE₀ ofInt coe_ofInt ofInt_surjective)

variable (Γ : AddSubgroup (Fin 3 → ℝ))

/-! ## §2 — The action is by isometries of `H³`

Two facts that together say `Γ` acts on hyperbolic space, not merely on `ℝ³`: it
preserves the upper half-space, and it preserves the volume. -/

/-- **`Γ` acts on `H³`.** A translation with a vertical component would move points out
of (or into) the upper half-space; a horizontal one cannot. -/
theorem vadd_mem_upperHalfSpace [IsHorizontal Γ] (g : Γ) {p : Fin 3 → ℝ}
    (hp : p ∈ upperHalfSpace) : g +ᵥ p ∈ upperHalfSpace := by
  simpa only [upperHalfSpace, Set.mem_setOf_eq, vadd_height Γ g p] using hp

/-- **`Γ` preserves hyperbolic volume — the load-bearing fact.**

Discharged by the corpus's `hypVolume_add_left`, whose `v 2 = 0` hypothesis is exactly
membership in `horizontal`. This instance is what lets the quotient volume below be
*derived* rather than posited. -/
instance vaddInvariantMeasure [IsHorizontal Γ] :
    VAddInvariantMeasure Γ (Fin 3 → ℝ) hypVolume where
  measure_preimage_vadd g _s hs := hypVolume_add_left (height_eq_zero Γ g) hs

/-! ## §4 — The volume of the quotient is well defined

The payoff. `IsAddFundamentalDomain.measure_eq` needs the action to preserve the
measure; §2 supplies that from `hypDensity = 1/z³`, so nothing is assumed. -/

/-- **The hyperbolic volume of `H³/Γ` does not depend on the fundamental domain.**

This is what it means for the quotient to *have* a volume. Compare
`Encounter.MostowRigidity.volume`, which is a real supplied by an instance — here the
number is determined by the measure and the group. -/
theorem hypVolume_eq_of_isAddFundamentalDomain [IsHorizontal Γ] [Countable Γ]
    {D₁ D₂ : Set (Fin 3 → ℝ)}
    (h₁ : IsAddFundamentalDomain Γ D₁ hypVolume)
    (h₂ : IsAddFundamentalDomain Γ D₂ hypVolume) :
    hypVolume D₁ = hypVolume D₂ :=
  h₁.measure_eq h₂

/-! ## §5–§6 — The hypotheses are inhabited; a fundamental domain exists

Horizontal groups with nonzero elements exist: the rank-1 lattice `latticeE₀ = ℤ·e₀`
(`QOU.Core.HorizontalTranslationGroup`, re-exported above) is horizontal, nontrivial and
countable. The unit slab `0 ≤ x < 1` is a fundamental domain for it, which makes §4 an
applicable theorem rather than a conditional over a possibly empty hypothesis. -/

/-- **The unit slab** in the first coordinate. -/
def slab : Set (Fin 3 → ℝ) := {p | p 0 ∈ Set.Ico (0 : ℝ) 1}

theorem measurableSet_slab : MeasurableSet slab :=
  measurableSet_Ico.preimage (measurable_pi_apply 0)

/-- **The slab is a fundamental domain for the rank-1 lattice.**

Existence and uniqueness of the representative are the two halves of `Int.fract`: the
translate landing in the slab is `-⌊x 0⌋`, and two integers whose difference is less
than `1` in absolute value are equal. -/
theorem isAddFundamentalDomain_slab :
    IsAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) slab hypVolume := by
  refine IsAddFundamentalDomain.mk' measurableSet_slab.nullMeasurableSet ?_
  intro x
  -- the first coordinate of `g +ᵥ x`, for `g` the integer multiple `n • e₀`
  have coord : ∀ n : ℤ, (ofInt (R := ℝ) n +ᵥ x) 0 = (n : ℝ) + x 0 := by
    intro n
    rw [vadd_def, Pi.add_apply, coe_ofInt, zsmul_e₀_apply_zero]
  refine ⟨ofInt (R := ℝ) (-⌊x 0⌋), ?_, ?_⟩
  · -- existence: `-⌊x 0⌋ + x 0` is the fractional part, which lies in `[0, 1)`
    simp only [slab, Set.mem_setOf_eq, coord, Int.cast_neg]
    constructor
    · have := Int.floor_le (x 0); linarith
    · have := Int.lt_floor_add_one (x 0); linarith
  · -- uniqueness: the slab condition pins `⌊x 0⌋`, via `Int.floor_eq_iff`
    rintro g hg
    obtain ⟨m, hm⟩ := exists_zsmul_of_mem_latticeE₀ g
    have hgx : (g +ᵥ x) 0 = (m : ℝ) + x 0 := by
      rw [vadd_def, Pi.add_apply, hm, zsmul_e₀_apply_zero]
    simp only [slab, Set.mem_setOf_eq, hgx, Set.mem_Ico] at hg
    have hfloor : ⌊x 0⌋ = -m := by
      rw [Int.floor_eq_iff]
      constructor
      · push_cast; linarith [hg.1]
      · push_cast; linarith [hg.2]
    apply Subtype.ext
    rw [hm, coe_ofInt, hfloor, neg_neg]

/-- **The volume of `H³ / latticeE₀` is well defined and computed by the slab.**

Instantiates §4 at the fundamental domain of §6: any other fundamental domain for this
lattice carries the same hyperbolic volume. Nothing here is assumed — the invariance
came from `hypDensity`, and the domain was exhibited. -/
theorem hypVolume_eq_slab_of_isAddFundamentalDomain
    {D : Set (Fin 3 → ℝ)} (hD : IsAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) D hypVolume) :
    hypVolume D = hypVolume slab :=
  hypVolume_eq_of_isAddFundamentalDomain (latticeE₀ : AddSubgroup (Fin 3 → ℝ)) hD isAddFundamentalDomain_slab

end QOU.Archimedean.HyperbolicQuotient
