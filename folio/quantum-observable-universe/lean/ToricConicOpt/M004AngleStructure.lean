/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Set.Function
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The `m004` (`4₁` Figure-Eight) Angle-Structure Polytope: Symmetry, Fixed Locus, and Casson–Rivin Optimum

Bean `qou-krvm`, partial discharge; docstring updated for `qou-mlgp` (Gaps 1–3).

CONTEXT (PR #4513).  `SymmetricOptimum.optima_coincide` proves, in general,
that two concave symmetry-invariant objectives on a symmetric convex set share
a maximiser — the structural explanation for the measured
`‖x_geom − x_LP‖ = 2.4e-16`.  Bean `qou-krvm` lists four hypotheses:

  (i)   the polytope is stable under a symmetry group acting linearly;
  (ii)  the symmetric point is UNIQUE;
  (iii) the Casson–Rivin min-angle objective is concave and invariant;
  (iv)  the volume functional is concave and invariant (Rivin; Mathlib itself
        carries no Clausen/Lobachevsky or ideal-tetrahedron volume theory,
        whereas QOU supplies a sorry-free volume and strict-concavity stack —
        see Honesty Boundary below).

This file settles (i) for `m004`, **refutes (ii) as stated**, repairs it, and
proves the repaired conclusion.  (iv)'s strict concavity and unique global
maximiser on the `m004` Casson–Rivin affine gluing slice are proved in QOU's
ideal-tetrahedron volume stack (`BlochWignerLobachevsky`, `RivinConcavity`,
`RivinConcavitySimplex`, `RivinAffineSliceStrictConcavity`, and
`MultiTetVolumeConcave`); this file's min-angle route stays independent of
that analytic subgraph so `ToricConicOpt` remains pure linear/order algebra.

## `(ii)` Is False for `m004`

The bean expected the symmetric point to be unique.  It is not.  The subgroup
of coordinate permutations preserving the `m004` generalised-angle affine set
has order 4, and its fixed locus inside that set is a **LINE**, not a point:

    (α₁, β₁, γ₁, α₂, β₂, γ₂) = (t, 1 − 2t, t, 1 − 2t, t, t),   t ∈ ℝ

(`fixed_iff_line`, an `iff` — so this is the exact fixed locus, not a
containment).  Symmetry alone therefore does NOT pin the optimum, and
`symmetric_point_optimal` cannot be applied to `m004` as the bean envisaged.

## The Repair, and Why It Still Works

Symmetry does most of the work anyway: it cuts the 3-dimensional feasible set
down to ONE dimension, and on that line the Casson–Rivin objective finishes
the job by itself.  Every coordinate of a fixed point is `t` or `1 − 2t`, so
the minimum angle is `min t (1 − 2t)`, which is **uniquely** maximised at
`t = 1/3` (`minAngleOnLine_lt_of_ne`) — the regular ideal tetrahedron, every
angle `1/3` in `π`-units.  Hence `regular_maximises_on_fixed_locus`.

Composed with the already-proved `exists_symmetric_maximiser` (some global
maximiser is symmetric), this gives the substance the bean asked for: the
regular point is a Casson–Rivin max-min-angle optimum for `m004`.

## Honesty Boundary (`qou-mlgp` Gaps 1–3)

* What is proved *in this file* is that the regular point is **AN** optimum of
  the min-angle objective, not **THE** optimum: a `min` of linear forms is
  concave but NOT strictly concave.
* While **Mathlib** has no Clausen/Lobachevsky or ideal-tetrahedron volume
  theory (`qou-mlgp` Gap 1), **QOU** supplies the full sorry-free analytic
  volume and Rivin strict-concavity stack inside `QOU/Transcendental/`:
  - `QOU/Transcendental/MathlibExt/BlochWignerLobachevsky.lean` (`Cl_2`, `Lob`,
    `BlochWigner_lob`, ideal-tetrahedron dihedral angles summing to `π`);
  - `QOU/Transcendental/BraidKnotOctonion/RivinConcavity.lean` (`hasDerivAt_Lob`,
    `hasDerivAt_deriv_Lob : Λ″ = −cot`, sum-of-squares tangent Hessian
    `cot_quadratic_pos`, `strictConcaveOn_tetVolLine`);
  - `QOU/Transcendental/BraidKnotOctonion/RivinConcavitySimplex.lean` &
    `MultiTetVolumeConcave.lean` (simplex & block-coupled polytope concavity);
  - `QOU/Transcendental/BraidKnotOctonion/RivinAffineSliceStrictConcavity.lean`
    (`strictConcaveOn_of_line_deriv2_neg`, `strictConcaveOn_idealSimplexVolume`,
    `strictConcaveOn_triangulationAngleSlice`, and
    `m004_regular_strict_global_maximizer`, proving `θ_{i,j} = π/3` is the
    unique strict global maximiser of `∑ Λ(θ)` on SnapPy's `m004` affine gluing
    slice).
  What (iv) still lacks is only the topological/geometric identification that
  `IdealTriangulation.volume` is a topological 3-manifold invariant (Thurston
  hyperbolisation + Mostow rigidity; beans `qou-7y3g`, `qou-idvt` T2).
* The constraint data is not invented.  `tet₁/tet₂/edge₁/edge₂` are SnapPy's
  `m004` gluing equations in `π`-units (`borromean_angle_structure_lp_probe.py`).
  The order-4 symmetry group was verified by exhaustive search over all 720
  coordinate permutations.

Archimedean (`ℝ`): ordering and `min` over `ℝ` (§7c).

-- Ref: [leitner2026] computations/probes/qbeta_sdp_angle_offset_theta_probe.py
-- Ref: [garoufalidis2012] arXiv:1208.1663 §2.2–2.3 (generalised angle structures)
-- Ref: [rivin1994] Ann. of Math. 139 (1994) 553–580
-/

set_option autoImplicit false

namespace QOU.Knot.M004AngleStructure

/-- **The m004 generalised angle structure**, in π-units, on the six tetrahedron
angles `(α₁, β₁, γ₁, α₂, β₂, γ₂)`.

`tet₁`/`tet₂` are the per-tetrahedron sums; `edge₁`/`edge₂` are SnapPy's two
edge equations for m004. The four are rank 3 (the edge sum is twice the tet
sum), matching the 3-dimensional solution space the LP was solved over. -/
structure GA (α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ) : Prop where
  tet₁ : α₁ + β₁ + γ₁ = 1
  tet₂ : α₂ + β₂ + γ₂ = 1
  edge₁ : 2 * α₁ + β₁ + α₂ + 2 * γ₂ = 2
  edge₂ : β₁ + 2 * γ₁ + α₂ + 2 * β₂ = 2

/-- Strict positivity of all six angles — the open part of the polytope. -/
structure Positive (α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ) : Prop where
  hα₁ : 0 < α₁
  hβ₁ : 0 < β₁
  hγ₁ : 0 < γ₁
  hα₂ : 0 < α₂
  hβ₂ : 0 < β₂
  hγ₂ : 0 < γ₂

/-! ## (i) The polytope is stable under an order-4 permutation group -/

/-- **Generator σ**: `(α₁,β₁,γ₁,α₂,β₂,γ₂) ↦ (γ₁,β₁,α₁,α₂,γ₂,β₂)`.
It preserves `GA` by SWAPPING the two edge equations. -/
theorem GA.sigma {α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ} (h : GA α₁ β₁ γ₁ α₂ β₂ γ₂) :
    GA γ₁ β₁ α₁ α₂ γ₂ β₂ :=
  { tet₁ := by linarith [h.tet₁]
    tet₂ := by linarith [h.tet₂]
    edge₁ := by linarith [h.edge₂]
    edge₂ := by linarith [h.edge₁] }

/-- **Generator τ**: `(α₁,β₁,γ₁,α₂,β₂,γ₂) ↦ (β₂,α₂,γ₂,β₁,α₁,γ₁)`.
It preserves `GA` by swapping BOTH the tetrahedra and the edge equations. -/
theorem GA.tau {α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ} (h : GA α₁ β₁ γ₁ α₂ β₂ γ₂) :
    GA β₂ α₂ γ₂ β₁ α₁ γ₁ :=
  { tet₁ := by linarith [h.tet₂]
    tet₂ := by linarith [h.tet₁]
    edge₁ := by linarith [h.edge₂]
    edge₂ := by linarith [h.edge₁] }

/-- Positivity is permutation-invariant, so it survives σ. -/
theorem Positive.sigma {α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ} (h : Positive α₁ β₁ γ₁ α₂ β₂ γ₂) :
    Positive γ₁ β₁ α₁ α₂ γ₂ β₂ :=
  ⟨h.hγ₁, h.hβ₁, h.hα₁, h.hα₂, h.hγ₂, h.hβ₂⟩

/-- Likewise for τ. -/
theorem Positive.tau {α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ} (h : Positive α₁ β₁ γ₁ α₂ β₂ γ₂) :
    Positive β₂ α₂ γ₂ β₁ α₁ γ₁ :=
  ⟨h.hβ₂, h.hα₂, h.hγ₂, h.hβ₁, h.hα₁, h.hγ₁⟩

/-! ## (ii) The fixed locus is a LINE — the bean's hypothesis, refuted -/

/-- Being fixed by both generators. -/
def Fixed (α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ) : Prop :=
  (γ₁ = α₁ ∧ γ₂ = β₂) ∧ (β₂ = α₁ ∧ α₂ = β₁ ∧ γ₂ = γ₁)

/-- **The exact fixed locus of the symmetry group, as an `iff`.**

A feasible point is fixed by both generators **iff** it lies on the line
`(t, 1 − 2t, t, 1 − 2t, t, t)`.  Because this is an iff, it settles the bean's
hypothesis (ii) NEGATIVELY: the fixed set is one-dimensional, so the symmetric
point is not unique and symmetry alone cannot pin the optimum. -/
theorem fixed_iff_line {α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ} (h : GA α₁ β₁ γ₁ α₂ β₂ γ₂) :
    Fixed α₁ β₁ γ₁ α₂ β₂ γ₂ ↔
      (β₁ = 1 - 2 * α₁ ∧ γ₁ = α₁ ∧ α₂ = 1 - 2 * α₁ ∧ β₂ = α₁ ∧ γ₂ = α₁) := by
  constructor
  · rintro ⟨⟨hγ₁, hγ₂⟩, hβ₂, hα₂, hγ₂'⟩
    refine ⟨by linarith [h.tet₁], hγ₁, ?_, hβ₂, by linarith⟩
    rw [hα₂]; linarith [h.tet₁]
  · rintro ⟨hβ₁, hγ₁, hα₂, hβ₂, hγ₂⟩
    exact ⟨⟨hγ₁, by rw [hγ₂, hβ₂]⟩, hβ₂, by rw [hα₂, hβ₁], by rw [hγ₂, hγ₁]⟩

/-- The regular point `(1/3, …, 1/3)` — two regular ideal tetrahedra — is
feasible. -/
theorem GA_regular : GA (1/3) (1/3) (1/3) (1/3) (1/3) (1/3) :=
  { tet₁ := by norm_num, tet₂ := by norm_num
    edge₁ := by norm_num, edge₂ := by norm_num }

theorem Positive_regular : Positive (1/3) (1/3) (1/3) (1/3) (1/3) (1/3) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- The regular point is on the fixed line, at `t = 1/3`. -/
theorem Fixed_regular : Fixed (1/3) (1/3) (1/3) (1/3) (1/3) (1/3) :=
  ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩

/-! ## (iii) Casson–Rivin on the fixed line: a unique maximiser -/

/-- The minimum angle at a point of the fixed line.  Every coordinate is `t` or
`1 - 2t`, so the whole objective collapses to a two-term `min`. -/
noncomputable def minAngleOnLine (t : ℝ) : ℝ := min t (1 - 2 * t)

@[simp] theorem minAngleOnLine_regular : minAngleOnLine (1/3) = 1/3 := by
  unfold minAngleOnLine; norm_num

/-- **The Casson–Rivin objective is uniquely maximised at the regular point.**
Off `t = 1/3` the minimum angle is strictly smaller — below it because `t`
itself is, above it because `1 - 2t` is.

This is what replaces the bean's false hypothesis (ii): the symmetry cuts the
feasible set to a line, and the objective — not the symmetry — picks the point
on it. -/
theorem minAngleOnLine_lt_of_ne {t : ℝ} (ht : t ≠ 1/3) :
    minAngleOnLine t < 1/3 := by
  unfold minAngleOnLine
  rcases lt_or_gt_of_ne ht with h | h
  · exact lt_of_le_of_lt (min_le_left _ _) h
  · exact lt_of_le_of_lt (min_le_right _ _) (by linarith)

/-- Restated as a maximisation: on the fixed line the regular point is the
unique maximiser of the minimum angle. -/
theorem regular_maximises_on_fixed_locus (t : ℝ) :
    minAngleOnLine t ≤ minAngleOnLine (1/3) := by
  rcases eq_or_ne t (1/3) with rfl | ht
  · exact le_refl _
  · rw [minAngleOnLine_regular]; exact (minAngleOnLine_lt_of_ne ht).le

/-- …and strictly so away from it — the maximiser is unique. -/
theorem regular_unique_on_fixed_locus {t : ℝ} (ht : t ≠ 1/3) :
    minAngleOnLine t < minAngleOnLine (1/3) := by
  rw [minAngleOnLine_regular]; exact minAngleOnLine_lt_of_ne ht

/-- Positivity confines the fixed line to `0 < t < 1/2`; the regular point sits
strictly inside, so it is not a boundary artefact. -/
theorem fixed_positive_iff {t : ℝ} :
    Positive t (1 - 2*t) t (1 - 2*t) t t ↔ (0 < t ∧ t < 1/2) := by
  constructor
  · intro h; exact ⟨h.hα₁, by linarith [h.hβ₁]⟩
  · rintro ⟨h0, h1⟩
    exact ⟨h0, by linarith, h0, by linarith, h0, h0⟩

/-- The fixed line is genuinely inside the polytope: every `t ∈ (0, 1/2)` gives
a feasible positive point.  So the one-dimensionality in `fixed_iff_line` is a
real degree of freedom, not an empty set. -/
theorem GA_on_line (t : ℝ) : GA t (1 - 2*t) t (1 - 2*t) t t :=
  { tet₁ := by ring, tet₂ := by ring, edge₁ := by ring, edge₂ := by ring }

/-- The first coordinate permutation, on `(α₁, β₁, γ₁, α₂, β₂, γ₂)` over any commutative ring. -/
def sig {R : Type*} (x : Fin 6 → R) : Fin 6 → R := ![x 2, x 1, x 0, x 3, x 5, x 4]
/-- The second coordinate permutation. -/
def tau {R : Type*} (x : Fin 6 → R) : Fin 6 → R := ![x 4, x 3, x 5, x 1, x 0, x 2]

/-- The two tetrahedron equations and the two edge equations. -/
def angleSet (R : Type*) [CommRing R] : Set (Fin 6 → R) :=
  {x | x 0 + x 1 + x 2 = 1 ∧ x 3 + x 4 + x 5 = 1 ∧ 2 * x 0 + x 1 + x 3 + 2 * x 5 = 2 ∧
    x 1 + 2 * x 2 + x 3 + 2 * x 4 = 2}

/-- The point with `α₁ = a`, `β₁ = b`, `γ₂ = c`. -/
def anglePoint {R : Type*} [CommRing R] (p : R × R × R) : Fin 6 → R :=
  ![p.1, p.2.1, 1 - p.1 - p.2.1, 2 - 2 * p.1 - p.2.1 - 2 * p.2.2,
    2 * p.1 + p.2.1 + p.2.2 - 1, p.2.2]

/-- The two permutations are different commuting involutions, neither the identity; the edge equations
add up to twice the sum of the tetrahedron equations; and `α₁, β₁, γ₂` are free coordinates on the
affine set, which therefore has dimension `3`. -/
theorem symmetry_group_and_dimension (R : Type*) [CommRing R] :
    (∀ x : Fin 6 → R, sig (sig x) = x ∧ tau (tau x) = x ∧ sig (tau x) = tau (sig x)) ∧
    ((1 : R) ≠ 0 → (sig : (Fin 6 → R) → _) ≠ id ∧ (tau : (Fin 6 → R) → _) ≠ id ∧
      (sig : (Fin 6 → R) → _) ≠ tau) ∧
    (∀ x : Fin 6 → R, (2 * x 0 + x 1 + x 3 + 2 * x 5) + (x 1 + 2 * x 2 + x 3 + 2 * x 4) =
      2 * ((x 0 + x 1 + x 2) + (x 3 + x 4 + x 5))) ∧
    Set.BijOn anglePoint (Set.univ : Set (R × R × R)) (angleSet R) := by
  refine ⟨fun x => ⟨?_, ?_, ?_⟩, fun h => ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩, fun x => by ring,
    fun p _ => ?_, fun p _ r _ e => ?_, fun x hx => ⟨(x 0, x 1, x 5), trivial, ?_⟩⟩
  · funext i; fin_cases i <;> rfl
  · funext i; fin_cases i <;> rfl
  · funext i; fin_cases i <;> rfl
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 2)
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 4)
  · exact h (congrFun (congrFun e ![1, 0, 0, 0, 0, 0]) 2)
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [anglePoint] <;> ring
  · exact Prod.ext (congrFun e 0) (Prod.ext (congrFun e 1) (congrFun e 5))
  · obtain ⟨h1, h2, h3, -⟩ := hx
    funext i
    fin_cases i <;> simp [anglePoint]
    · linear_combination -h1
    · linear_combination -h3
    · linear_combination h3 - h2

/-- **Every item of the page.** (1) The two coordinate permutations preserve the affine set and
positivity. (2) A point of the affine set is fixed by both exactly when it is
`(t, 1 − 2t, t, 1 − 2t, t, t)` with `t = α₁`; each such point lies in the affine set, and it is
positive exactly for `0 < t < 1/2`. (3) `min t (1 − 2t)` has the unique maximum `1/3` at
`t = 1/3`. The regular point lies in the affine set, is positive and is fixed. Among the fixed
points of the affine set it is the only one whose smallest angle is largest. The two permutations are
different commuting involutions, neither the identity, so they generate a group of order `4`; the edge
equations add up to twice the sum of the tetrahedron equations; and the affine set is parametrised
bijectively by three free coordinates, over every commutative ring. -/
theorem symmetric_optimum_every_item :
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ →
      GA γ₁ β₁ α₁ α₂ γ₂ β₂ ∧ GA β₂ α₂ γ₂ β₁ α₁ γ₁) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, Positive α₁ β₁ γ₁ α₂ β₂ γ₂ →
      Positive γ₁ β₁ α₁ α₂ γ₂ β₂ ∧ Positive β₂ α₂ γ₂ β₁ α₁ γ₁) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ →
      (((γ₁, β₁, α₁, α₂, γ₂, β₂) = (α₁, β₁, γ₁, α₂, β₂, γ₂) ∧
          (β₂, α₂, γ₂, β₁, α₁, γ₁) = (α₁, β₁, γ₁, α₂, β₂, γ₂)) ↔
        (α₁, β₁, γ₁, α₂, β₂, γ₂) = (α₁, 1 - 2 * α₁, α₁, 1 - 2 * α₁, α₁, α₁))) ∧
    (∀ t : ℝ, GA t (1 - 2 * t) t (1 - 2 * t) t t ∧
      (Positive t (1 - 2 * t) t (1 - 2 * t) t t ↔ 0 < t ∧ t < 1 / 2)) ∧
    (min (1 / 3 : ℝ) (1 - 2 * (1 / 3)) = 1 / 3 ∧
      (∀ t : ℝ, min t (1 - 2 * t) ≤ min (1 / 3 : ℝ) (1 - 2 * (1 / 3))) ∧
      ∀ t : ℝ, t ≠ 1 / 3 → min t (1 - 2 * t) < min (1 / 3 : ℝ) (1 - 2 * (1 / 3))) ∧
    (GA (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) ∧
      Positive (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) ∧
      Fixed (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3) (1 / 3)) ∧
    (∀ α₁ β₁ γ₁ α₂ β₂ γ₂ : ℝ, GA α₁ β₁ γ₁ α₂ β₂ γ₂ → Fixed α₁ β₁ γ₁ α₂ β₂ γ₂ →
      (α₁, β₁, γ₁, α₂, β₂, γ₂) ≠ (1 / 3, 1 / 3, 1 / 3, 1 / 3, 1 / 3, 1 / 3) →
      min α₁ (min β₁ (min γ₁ (min α₂ (min β₂ γ₂)))) < 1 / 3) ∧
    (∀ x : Fin 6 → ℝ, x ∈ angleSet ℝ ↔ GA (x 0) (x 1) (x 2) (x 3) (x 4) (x 5)) ∧
    ∀ (R : Type*) [CommRing R],
      (∀ x : Fin 6 → R, sig (sig x) = x ∧ tau (tau x) = x ∧ sig (tau x) = tau (sig x)) ∧
      ((1 : R) ≠ 0 → (sig : (Fin 6 → R) → _) ≠ id ∧ (tau : (Fin 6 → R) → _) ≠ id ∧
        (sig : (Fin 6 → R) → _) ≠ tau) ∧
      (∀ x : Fin 6 → R, (2 * x 0 + x 1 + x 3 + 2 * x 5) + (x 1 + 2 * x 2 + x 3 + 2 * x 4) =
        2 * ((x 0 + x 1 + x 2) + (x 3 + x 4 + x 5))) ∧
      Set.BijOn anglePoint (Set.univ : Set (R × R × R)) (angleSet R) := by
  refine ⟨fun _ _ _ _ _ _ h => ⟨h.sigma, h.tau⟩, fun _ _ _ _ _ _ h => ⟨h.sigma, h.tau⟩, ?_,
    fun t => ⟨GA_on_line t, fixed_positive_iff⟩,
    ⟨minAngleOnLine_regular, regular_maximises_on_fixed_locus,
      fun _ ht => regular_unique_on_fixed_locus ht⟩,
    ⟨GA_regular, Positive_regular, Fixed_regular⟩, ?_,
    fun x => ⟨fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩, fun h => ⟨h.tet₁, h.tet₂, h.edge₁, h.edge₂⟩⟩,
    fun R _ => symmetry_group_and_dimension R⟩
  · intro α₁ β₁ γ₁ α₂ β₂ γ₂ h
    have k := fixed_iff_line h
    simp only [Fixed] at k
    simp only [Prod.mk.injEq, true_and]
    constructor
    · rintro ⟨⟨h1, -, h2, -⟩, h3, h4, h5, -⟩
      exact k.1 ⟨⟨h1, h2⟩, h3, h4, h5⟩
    · intro e
      obtain ⟨⟨h1, h2⟩, h3, h4, h5⟩ := k.2 e
      exact ⟨⟨h1, h1.symm, h2, h2.symm⟩, h3, h4, h5, h4.symm, h3.symm, h5.symm⟩
  · intro α₁ β₁ γ₁ α₂ β₂ γ₂ h hf hne
    obtain ⟨h1, h2, h3, h4, h5⟩ := (fixed_iff_line h).1 hf
    have ht : α₁ ≠ 1 / 3 := by
      intro e
      refine hne ?_
      rw [h1, h2, h3, h4, h5, e]
      norm_num
    have := minAngleOnLine_lt_of_ne ht
    rw [h1]
    exact (min_le_min_left _ (min_le_left _ _)).trans_lt this

end QOU.Knot.M004AngleStructure
