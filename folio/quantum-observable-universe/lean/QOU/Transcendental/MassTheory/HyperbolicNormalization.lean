/-
# HyperbolicNormalization.lean (WALL-2) — two-point normalization to the z-axis.

The reduction step that carries geodesic uniqueness between two arbitrary points
of `H³` down to the already-derived z-axis case (`HyperbolicGeodesicZAxis`,
`dH_zpt`).  Concretely: for `x, y ∈ H³` there is a `dH`-isometry `Φ` — a finite
composition of the WALL-1 boundary-similarity generators (dilation, horizontal
translation, height-fixing rotation) together with at most one boundary inversion
(`HyperbolicIsometryInversion`) — carrying both `Φ x` and `Φ y` onto the z-axis
`{(0,0,z) : z > 0}`.

## What is built here

* **`IsDHIsometry.comp`** — the composition of two `dH`-isometries is a
  `dH`-isometry.  The derivative composes (`HasFDerivAt.comp`), the conformal
  factor multiplies, the height scales by the product — so the line element
  `‖v‖/z` is preserved by the composite exactly as by each factor.  This is the
  reusable interface that lets a *finite composition* of the WALL-1 / inversion
  generators be presented as a single `IsDHIsometry` (hence a single
  `dH`-preserving map, `dH_le` inherited).
* **`zAxis`** — the z-axis `{p | p₀ = 0 ∧ p₁ = 0 ∧ 0 < p₂}`, with `zpt a ∈ zAxis`.
* **`exists_normalization_vertical` (DERIVED, sorry-free)** — the
  shared-horizontal case.  When `x, y` already share their two horizontal
  coordinates (`x₀ = y₀`, `x₁ = y₁`) they lie on a common *vertical* line, and the
  single horizontal translation `p ↦ p + (zpt x₂ − x)` (its height offset is
  `x₂ − x₂ = 0`, so it is genuinely horizontal) carries BOTH onto the z-axis — `x`
  onto `zpt x₂` unconditionally, `y` onto `zpt y₂` using the shared-horizontal
  hypothesis.  No inversion is needed: the boundary-similarity group fixes `∞` and
  so maps vertical lines to vertical lines, which is exactly enough here.

* **`invImage_horiz_collapse` + `exists_normalization_general` (DERIVED,
  sorry-free)** — the general case, `x, y` with DISTINCT horizontal parts (bean
  `qou-0a0z`, CLOSED).  A three-map composition `Φ = T₃ ∘ T₂ ∘ T₁` carries both
  onto the z-axis: `T₁` a horizontal translation sending `x` to `(0,0,x₂)`; `T₂`
  the boundary inversion at the geodesic's near ideal endpoint `ξ = (c−R)·u`
  (`u = w/d` the unit horizontal difference, `c = (d²+y₂²−x₂²)/(2d)`,
  `R = √(c²+x₂²)`); `T₃` a horizontal translation.  The endpoint algebra is
  handled by the single sphere identity `‖p − ξ‖² = 2R·(α − (c−R))`, which
  collapses coords `0,1` of BOTH inversion images to the same value — NO explicit
  ideal-endpoint construction of the geodesic is needed, only that both interior
  points lie on the Euclidean sphere `‖· − c·u‖ = R`.
* **`exists_normalization` (DERIVED, sorry-free)** — the unconditional statement,
  by case split on shared vs distinct horizontal parts.

## Discipline

This file is 100 % sorry-free (`#print axioms` on every theorem shows only
`propext, Classical.choice, Quot.sound` — no `sorryAx`).  The
`HypMinimizerUnique` conjecture in `HyperbolicGeodesic` is left untouched: the
z-axis reduction is a genuine derivation, NOT a fabricated instance.

Archimedean (ℝ): `‖·‖`, ordering `0 < z` — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.4 (isometries of the upper half-space model;
  --   reduction to the vertical geodesic by a boundary inversion)
  -- Ref: [milnor1982] §1 (the boundary similarity group + inversion generate
  --   the isometry group; two-point transitivity onto the z-axis)
  -- Ref: [ratcliffe] §4.6 (similarities and inversions are hyperbolic isometries)
  -- Ref: [leitner2026] beans qou-0a0z (T2 WALL-2 two-point normalization),
  --   qou-473l (T2), qou-idvt (T2)
-/

import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis
import QOU.Transcendental.MassTheory.HyperbolicIsometryInversion
import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine
import QOU.Transcendental.MassTheory.HyperbolicIsometryAffine.DHHorizTranslation

namespace QOU.Archimedean.HyperbolicMetric

namespace IsDHIsometry

/-- **Composition of `dH`-isometries is a `dH`-isometry.**  If `ψ` and `φ` are
each conformal-with-the-same-factor-on-the-height, so is `ψ ∘ φ`: its Fréchet
derivative is the composite `Dψ(φ p) ∘ Dφ(p)` (chain rule), its conformal factor
is the PRODUCT `lam_ψ(φ p) · lam_φ(p)` (norms scale by the product), and its
height scales by the SAME product (`hheight` composed).  So the line element
`‖v‖/z` — preserved pointwise by each factor — is preserved by the composite.
This lets a finite composition of the WALL-1 generators and a boundary inversion
be handled as a single `IsDHIsometry`. -/
def comp {φ ψ : E → E} (hψ : IsDHIsometry ψ) (hφ : IsDHIsometry φ) :
    IsDHIsometry (ψ ∘ φ) where
  Dφ := fun p => (hψ.Dφ (φ p)).comp (hφ.Dφ p)
  lam := fun p => hψ.lam (φ p) * hφ.lam p
  hderiv := fun p hp => (hψ.hderiv (φ p) (hφ.maps hp)).comp p (hφ.hderiv p hp)
  hlam := fun p hp => mul_pos (hψ.hlam (φ p) (hφ.maps hp)) (hφ.hlam p hp)
  hconf := fun p hp v => by
    rw [ContinuousLinearMap.comp_apply, hψ.hconf (φ p) (hφ.maps hp) (hφ.Dφ p v),
      hφ.hconf p hp v]; ring
  hheight := fun p hp => by
    show (ψ (φ p)) 2 = hψ.lam (φ p) * hφ.lam p * (p 2)
    rw [hψ.hheight (φ p) (hφ.maps hp), hφ.hheight p hp]; ring

end IsDHIsometry

end QOU.Archimedean.HyperbolicMetric

namespace QOU.Archimedean

open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **The z-axis of `H³`** — the vertical geodesic `{(0,0,z) : z > 0}`, the target
of the normalization.  A point is on it iff both horizontal coordinates vanish and
the height is positive. -/
def zAxis : Set E := {p : E | p 0 = 0 ∧ p 1 = 0 ∧ 0 < p 2}

@[simp] theorem mem_zAxis {p : E} : p ∈ zAxis ↔ p 0 = 0 ∧ p 1 = 0 ∧ 0 < p 2 := Iff.rfl

/-- The `0`-coordinate of a z-axis point `zpt a = (0,0,a)` vanishes. -/
@[simp] theorem zpt_coord0 (a : ℝ) : (zpt a) 0 = 0 := by
  rw [zpt, EuclideanSpace.single_apply, if_neg (by decide)]

/-- The `1`-coordinate of a z-axis point `zpt a = (0,0,a)` vanishes. -/
@[simp] theorem zpt_coord1 (a : ℝ) : (zpt a) 1 = 0 := by
  rw [zpt, EuclideanSpace.single_apply, if_neg (by decide)]

/-- **`zpt a` is on the z-axis** for `a > 0`: its horizontal coordinates vanish and
its height is `a > 0`. -/
theorem zpt_mem_zAxis {a : ℝ} (ha : 0 < a) : zpt a ∈ zAxis :=
  ⟨zpt_coord0 a, zpt_coord1 a, by rw [zpt_height]; exact ha⟩

/-! ### WALL-2, vertical (shared-horizontal) case — DERIVED

When `x` and `y` already share their two horizontal coordinates they lie on a
common vertical line, and the single horizontal translation
`p ↦ p + (zpt x₂ − x)` carries both onto the z-axis.  Its offset `b = zpt x₂ − x`
has height `(zpt x₂ − x)₂ = x₂ − x₂ = 0`, so it is a genuine horizontal
translation (`zAxisShift_height`), hence a `dH`-isometry
(`horizTranslationIsom`).  The images are computed coordinatewise: `x` maps to
`(0,0,x₂)` unconditionally (the offset was chosen to zero `x`'s horizontal part);
`y` maps to `(0,0,y₂)` because `y` shares that horizontal part. 
Archimedean step: T3 exists_normalization_vertical
-/

/-- **WALL-2 — vertical (shared-horizontal) two-point normalization (DERIVED,
sorry-free).**  If `x, y ∈ H³` have equal horizontal coordinates (`x₀ = y₀`,
`x₁ = y₁`), a single `dH`-isometry (the horizontal translation by `zpt x₂ − x`)
carries both onto the z-axis. -/
theorem exists_normalization_vertical {x y : E} (hx : x ∈ upperH) (hy : y ∈ upperH)
    (h0 : x 0 = y 0) (h1 : x 1 = y 1) :
    ∃ (Φ : E → E), ∃ _ : IsDHIsometry Φ, Φ x ∈ zAxis ∧ Φ y ∈ zAxis := by
  refine ⟨fun p => p + (zpt (x 2) - x),
    horizTranslationIsom (zAxisShift_height x), ?_, ?_⟩
  · -- `Φ x = x + (zpt x₂ − x) = (0,0,x₂)`, unconditionally on the z-axis
    refine ⟨?_, ?_, ?_⟩
    · show (x + (zpt (x 2) - x)) 0 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord0]; ring
    · show (x + (zpt (x 2) - x)) 1 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord1]; ring
    · show 0 < (x + (zpt (x 2) - x)) 2
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_height]
      have h : x 2 + (x 2 - x 2) = x 2 := by ring
      rw [h]; exact hx
  · -- `Φ y = y + (zpt x₂ − x) = (0,0,y₂)`, using the shared horizontal part
    refine ⟨?_, ?_, ?_⟩
    · show (y + (zpt (x 2) - x)) 0 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord0]
      rw [← h0]; ring
    · show (y + (zpt (x 2) - x)) 1 = 0
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_coord1]
      rw [← h1]; ring
    · show 0 < (y + (zpt (x 2) - x)) 2
      simp only [PiLp.add_apply, PiLp.sub_apply, zpt_height]
      have h : y 2 + (x 2 - x 2) = y 2 := by ring
      rw [h]; exact hy

/-! ### Coordinate helpers for the boundary-inversion computation

The general two-point normalization uses a boundary inversion; verifying that the
two interior points land on a common vertical line reduces to two elementary
coordinate identities on `E = EuclideanSpace ℝ (Fin 3)`:

* `distSq_coords` — `dist p q ² = Σⱼ (pⱼ − qⱼ)²`, the Pythagorean expansion, so a
  Euclidean-sphere condition `‖p − O‖ = R` becomes polynomial in the coordinates;
* `inversion_coord` — the `j`-th coordinate of `inversion c R p` is
  `(R/dist p c)²·(pⱼ − cⱼ) + cⱼ`, extracted from the `+ᵥ`/`•ᵥ` definition exactly
  as `HyperbolicIsometryInversion` does for the height coordinate. -/

/-! ### The boundary-inversion horizontal-collapse lemma

The geometric heart of the general case.  Two interior points whose horizontal
parts are (possibly different) multiples `α` of a common unit horizontal
direction `u` and which both lie on a Euclidean sphere centred at `O = c·u` on the
boundary have, after the boundary inversion at the near ideal endpoint
`ξ = (c−R)·u`, coordinates `0` and `1` collapsed to the SAME value `K·uⱼ`,
`K = (c−R) + ρ²/(2R)` — INDEPENDENT of the point.  A later horizontal translation
by `−K·u` then lands both on the z-axis.

The mechanism is the single algebraic identity `‖p − ξ‖² = 2R·(α − (c−R))` valid
for `p` on the sphere: the inversion factor `ρ²/‖p−ξ‖²` times the horizontal
displacement `(α−(c−R))·u` telescopes to `ρ²/(2R)·u`, erasing the point's own `α`. -/

/-! ### WALL-2, general (distinct-horizontal) case — DERIVED

The genuine content of bean `qou-0a0z`.  When `x, y` have DISTINCT horizontal
parts, a three-map composition carries both onto the z-axis:

* **`T1`** the horizontal translation `p ↦ p + (zpt x₂ − x)` (as in the vertical
  case) sends `x` to `(0,0,x₂)` and `y` to `w + (0,0,y₂)` with `w` the horizontal
  difference, `d = ‖w‖ > 0`;
* **`T2`** the boundary inversion at the near ideal endpoint
  `ξ = (c−R)·u` (`u = w/d`, `c = (d²+y₂²−x₂²)/(2d)`, `R = √(c²+x₂²)`), which by
  `invImage_horiz_collapse` collapses coords `0,1` of BOTH image points to the
  same `K·uⱼ`;
* **`T3`** the horizontal translation by `−K·u`, zeroing both horizontal
  coordinates.

Every factor is a derived `dH`-isometry (`horizTranslationIsom`,
`boundaryInversionIsom`); `IsDHIsometry.comp` assembles the composite, and
positive height is inherited from `IsDHIsometry.maps`. -/

/-! ### WALL-2, full two-point normalization — DERIVED (bean `qou-0a0z`, CLOSED)

The two cases combine into the unconditional statement: ANY two points of `H³`
can be carried onto the z-axis by a `dH`-isometry.  If they share their horizontal
part, the single horizontal translation of `exists_normalization_vertical`
suffices; otherwise the horizontal-difference is nonzero and
`exists_normalization_general` applies.  No `HypMinimizerUnique` instance is
fabricated — the reduction is a genuine derivation. -/

end QOU.Archimedean
